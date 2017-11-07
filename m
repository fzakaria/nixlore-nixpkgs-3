From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux.kernel: enable build of stk1160 modules
Date: Tue, 07 Nov 2017 15:39:46 +0000
Message-ID: <31364.rc149407366@nixpkgs.nixlore.dev>
In-Reply-To: <31364.patch.7d6e8391e6a7@nixpkgs.nixlore.dev>
References: <31364@nixpkgs.nixlore.dev> <31364.patch.7d6e8391e6a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31364#discussion_r149407366
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -573,6 +573,9 @@ with stdenv.lib;
>    ''}
>    MEDIA_USB_SUPPORT y
>    MEDIA_PCI_SUPPORT y
> +  MEDIA_ANALOG_TV_SUPPORT y
> +  VIDEO_STK1160_COMMON m
> +  VIDEO_STK1160_AC97 y

Which kernel version has `VIDEO_STK1160_AC97`? I only see:
````
drivers/media/usb/Makefile:obj-$(CONFIG_VIDEO_STK1160) += stk1160/
drivers/media/usb/stk1160/Kconfig:config VIDEO_STK1160_COMMON
drivers/media/usb/stk1160/Kconfig:config VIDEO_STK1160
drivers/media/usb/stk1160/Kconfig:      depends on VIDEO_STK1160_COMMON
drivers/media/usb/stk1160/Makefile:obj-$(CONFIG_VIDEO_STK1160) += stk1160.o
````
