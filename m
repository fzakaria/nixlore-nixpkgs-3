From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 21 Nov 2017 12:29:28 +0000
Message-ID: <30882.rc152260271@nixpkgs.nixlore.dev>
In-Reply-To: <30882.patch.eab6818c4a07@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.patch.eab6818c4a07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r152260271
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -43,12 +43,13 @@ let
> [...]
> -    crossAttrs = {
> -      makeFlags = [
> -        "ARCH=${hostPlatform.platform.kernelArch}"
> +    makeFlags = stdenv.lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform)
> +      [
>          "CROSS_COMPILE=${stdenv.cc.prefix}"
> +        "HOSTCC=${buildPackages.stdenv.cc.prefix}gcc"
> +        "HOSTCFLAGS+=-I${stdenv.lib.getDev buildPackages.openssl}/include"

Why isn't `nativeBuildInputs = [ openssl ];` enough?
