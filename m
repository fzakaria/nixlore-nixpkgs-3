From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: Fix build for systems without PIE support (armv7l 32 bit)
Date: Tue, 29 Dec 2026 08:55:08 +0000
Message-ID: <607723.rc5083808623@nixpkgs.nixlore.dev>
In-Reply-To: <607723.rc5073828379@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev> <607723.rc5073828379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723#discussion_r5083808623
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
> @@ -30,14 +33,28 @@ stdenv.mkDerivation {
> [...]
>        mkdir -p $out/bin
>        $CC $CFLAGS ${./wrapper.c} -I${unsecvars} -o $out/bin/security-wrapper
>      '';
> +  # PAM, sudo and friends execve these wrappers by path, so a wrapper with a
> +  # PT_INTERP that does not exist on NixOS fails with ENOENT and takes all
> +  # password authentication down with it. That is silent at build time, so
> +  # check for it rather than shipping a broken setuid binary.
> +  doInstallCheckPhase = stdenv.hostPlatform.isStatic;

@GrimmTheShrimp apparently `installCheckPhase` doesn't run when `buildPlatform` cannot execute on `hostPlatform`, so in order for this check to be useful for people that cross compile full systems, we'll have to revert to `installPhase`..
