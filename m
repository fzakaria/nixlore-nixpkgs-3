From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-headers: Improve derivation, removing cross arg
Date: Thu, 24 Aug 2017 14:26:10 +0000
Message-ID: <28519.rc135029460@nixpkgs.nixlore.dev>
In-Reply-To: <28519.patch.791ce593ce06@nixpkgs.nixlore.dev>
References: <28519@nixpkgs.nixlore.dev> <28519.patch.791ce593ce06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28519#discussion_r135029460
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

I think this fallback code (when `kernelArch` is not defined) should really go away.
