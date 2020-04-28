From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: Support build on macOS
Date: Tue, 28 Apr 2020 11:21:13 +0000
Message-ID: <85603.rc416534134@nixpkgs.nixlore.dev>
In-Reply-To: <85603.rc416532417@nixpkgs.nixlore.dev>
References: <85603@nixpkgs.nixlore.dev> <85603.rc416532417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85603#discussion_r416534134
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -12,7 +25,17 @@ else if stdenv.isAarch64 then
>  else
>    throw "Unsupported architecture";
>  
> -edk2 = stdenv.mkDerivation {
> +buildStdenv = if stdenv.isDarwin then

That would suggest that the clang build would work on Linux if `stdenv` is overridden with something using clang, which is not the case. Because of the edk2 build system, clang only works on macOS.
