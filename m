From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPatches: mac nvme t2 support
Date: Thu, 15 Aug 2019 11:06:29 +0000
Message-ID: <66576.rc314263995@nixpkgs.nixlore.dev>
In-Reply-To: <66576.patch.13d5fc4232b0@nixpkgs.nixlore.dev>
References: <66576@nixpkgs.nixlore.dev> <66576.patch.13d5fc4232b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66576#discussion_r314263995
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/mac-nvme-t2.patch b/pkgs/os-specific/linux/kernel/mac-nvme-t2.patch
> @@ -0,0 +1,283 @@
> [...]
> ++		 * If our IO queue size isn't the default, update the setting
> ++		 * in CC:IOSQES.
> ++		 */
> ++		if (ctrl->iosqes != NVME_NVM_IOSQES) {
> ++			ctrl->ctrl_config &= ~(0xfu << NVME_CC_IOSQES_SHIFT);
> ++			ctrl->ctrl_config |= ctrl->iosqes << NVME_CC_IOSQES_SHIFT;
> ++			ret = ctrl->ops->reg_write32(ctrl, NVME_REG_CC,
> ++						     ctrl->ctrl_config);

That part might need some testing on different devices. But since this patch is not applied by default, it should be safe to have it in nixpkgs.
