.PHONY: push help pull
# 配置远端分支，按需改成 origin/master
BRANCH ?= origin/main

# 帮助提示
help:
	@echo "使用规范：make push msg=\"提交注释\""
	@echo "示例：make push msg=\"add makefile，新增git一键推送脚本\""

# 一键提交推送
push:
ifdef msg
	@echo "===== 1.全部文件加入暂存 ====="
	git add .
	@echo "===== 2.本地提交：$(msg) ====="
	git commit -m "$(msg)"
	@echo "===== 3.拉取远端代码避免冲突 ====="
	git pull $(BRANCH)
	@echo "===== 4.推送至远程仓库 ====="
	git push $(BRANCH)
	@echo "✅ 代码推送完成！"
else
	@echo "❌ 参数缺失！正确命令：make push msg=\"你的提交说明\""
endif

# 附加：一键拉取远端代码
pull:
	git pull $(BRANCH)
	@echo "✅ 拉取远端代码完毕"