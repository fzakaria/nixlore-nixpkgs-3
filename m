From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-headers: Improve derivation, removing cross arg
Date: Sat, 26 Aug 2017 23:15:01 +0000
Message-ID: <28519.rc135399543@nixpkgs.nixlore.dev>
In-Reply-To: <28519.rc135029460@nixpkgs.nixlore.dev>
References: <28519@nixpkgs.nixlore.dev> <28519.rc135029460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28519#discussion_r135399543
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/4.4.nix b/pkgs/os-specific/linux/kernel-headers/4.4.nix
> @@ -1,43 +1,35 @@
> [...]
> -    if cross != null then cross.platform.kernelArch else
> -    if stdenv.system == "i686-linux" then "i386" else
> -    if stdenv.system == "x86_64-linux" then "x86_64" else
> -    if stdenv.system == "powerpc-linux" then "powerpc" else
> -    if stdenv.isArm then "arm" else
> -    if stdenv.platform ? kernelArch then stdenv.platform.kernelArch else
> -    abort "don't know what the kernel include directory is called for this platform";
> +  platform = hostPlatform.platform.kernelArch or (

`kernelArch` is always defined because the kernel derivation uses it unconditionally. And it must not be something else than `kernelArch` because the name we need to pass here is not something standard but an implementation detail of the Linux kernel.
