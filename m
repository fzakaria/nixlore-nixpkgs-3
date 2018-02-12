From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: don't add HOSTCC to PATH during build
Date: Mon, 12 Feb 2018 18:54:19 +0000
Message-ID: <34882.rc167651769@nixpkgs.nixlore.dev>
In-Reply-To: <34882.patch.3d24c5eeccf8@nixpkgs.nixlore.dev>
References: <34882@nixpkgs.nixlore.dev> <34882.patch.3d24c5eeccf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34882#discussion_r167651769
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -267,7 +267,8 @@ stdenv.mkDerivation ((drvAttrs config hostPlatform.platform kernelPatches config
>    hardeningDisable = [ "bindnow" "format" "fortify" "stackprotector" "pic" ];
>  
>    makeFlags = commonMakeFlags ++ [
> -    "HOSTCC=${buildPackages.stdenv.cc.targetPrefix}gcc"
> +    "CC=${stdenv.cc}/bin/cc"

still need the `stdenv.cc.targetPrefix` like below, but otherwise good. Thanks!
