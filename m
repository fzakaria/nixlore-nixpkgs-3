From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux.kernel: enable build of stk1160 modules
Date: Tue, 07 Nov 2017 17:03:23 +0000
Message-ID: <31364.rc149437797@nixpkgs.nixlore.dev>
In-Reply-To: <31364.rc149407366@nixpkgs.nixlore.dev>
References: <31364@nixpkgs.nixlore.dev> <31364.rc149407366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31364#discussion_r149437797
X-GitHub-Login: makefu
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

4.9 kernel still has it (which i am using right now). It seems to have been removed with https://patchwork.linuxtv.org/patch/37808/ . according to https://cateee.net/lkddb/web-lkddb/VIDEO_STK1160_AC97.html it is available in "Linux kernels: 3.7–3.19, 4.0–4.10, 4.10+HEAD"

I will make this a conditional just like the other options which are only available in certain kernel versions
