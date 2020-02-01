From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: 4.19.16 -> 5.5
Date: Sat, 01 Feb 2020 06:47:36 +0000
Message-ID: <78994.rc373762715@nixpkgs.nixlore.dev>
In-Reply-To: <78994.patch.d48e99d91221@nixpkgs.nixlore.dev>
References: <78994@nixpkgs.nixlore.dev> <78994.patch.d48e99d91221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78994#discussion_r373762715
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/no-relocs.patch b/pkgs/os-specific/linux/kernel-headers/no-relocs.patch
> @@ -1,13 +1,7 @@
> [...]
>  +++ b/arch/x86/Makefile
> -@@ -239,7 +239,7 @@ ifdef CONFIG_RETPOLINE
> - endif
> - 
> +@@ -231,3 +231,3 @@ endif
>   archscripts: scripts_basic
>  -	$(Q)$(MAKE) $(build)=arch/x86/tools relocs
>  +	$(Q)$(MAKE) $(build)=arch/x86/tools

This is still needed, otherwise compilation fails without `elf.h`.
