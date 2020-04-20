From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: Support build on macOS
Date: Mon, 20 Apr 2020 11:34:15 +0000
Message-ID: <85603.rc411305428@nixpkgs.nixlore.dev>
In-Reply-To: <85603.rc411295349@nixpkgs.nixlore.dev>
References: <85603@nixpkgs.nixlore.dev> <85603.rc411295349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85603#discussion_r411305428
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -25,8 +43,10 @@ edk2 = stdenv.mkDerivation {
> [...]
>    buildInputs = [ libuuid pythonEnv ];
>  
> -  makeFlags = [ "-C BaseTools" ];
> -  NIX_CFLAGS_COMPILE = "-Wno-return-type -Wno-error=stringop-truncation";
> +  makeFlags = [ "-C BaseTools" ]
> +    ++ lib.optional (stdenv.isDarwin) [ "BUILD_CC=clang BUILD_CXX=clang++ BUILD_AS=clang" ];
> +
> +  NIX_CFLAGS_COMPILE = "-Wno-return-type" + lib.optionalString (!stdenv.isDarwin) " -Wno-error=stringop-truncation";

Actually, I took the liberty to go with `stdenv.cc.isGNU` then, because it makes more sense to me. Let me know if I should go back to the negated one.
