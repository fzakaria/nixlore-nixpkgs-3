From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Mon, 20 Aug 2018 15:43:54 +0000
Message-ID: <45340.rc211310433@nixpkgs.nixlore.dev>
In-Reply-To: <45340.rc211170158@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev> <45340.rc211170158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#discussion_r211310433
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
> @@ -325,6 +331,10 @@ stdenv.mkDerivation ({
>      ]
>      ++ optional (targetPlatform == hostPlatform && targetPlatform.libc == "musl") "--disable-libsanitizer"
>      ++ optional (targetPlatform.isAarch64) "--enable-fix-cortex-a53-843419"
> +    ++ optionals (targetPlatform.isPower && targetPlatform.libc == "glibc") [
> +      "--with-long-double-128"
> +      "--enable-softfloat"

AFAICS platform-flags only has `--with-xyz=abc` with a select few 'xyz'. Unless you'd like me to extend it …

(Also, __float128 being required is only for the combination glibc, little endian, 64 bits … I might actually want to check endianness and word size too …)
