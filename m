From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-headers: Improve derivation, removing cross arg
Date: Sat, 26 Aug 2017 23:13:57 +0000
Message-ID: <28519.rc135399528@nixpkgs.nixlore.dev>
In-Reply-To: <28519.rc135029286@nixpkgs.nixlore.dev>
References: <28519@nixpkgs.nixlore.dev> <28519.rc135029286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28519#discussion_r135399528
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/4.4.nix b/pkgs/os-specific/linux/kernel-headers/4.4.nix
> @@ -1,43 +1,35 @@
> [...]
> -    then stdenv.platform.kernelHeadersBaseConfig
> -    else cross.platform.kernelHeadersBaseConfig;
> -
> +  inherit (hostPlatform.platform) kernelHeadersBaseConfig;
>  in
>  
> -stdenv.mkDerivation {
> +stdenvNoCC.mkDerivation {

Such thing also belongs to the standard build environment even when cross compiling (e.g Buildroot and Yocto do). If nixpkgs doesn't anymore then *that* needs fixing instead.
