From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: improve compiler wrapper
Date: Tue, 20 Sep 2016 06:11:57 +0000
Message-ID: <18739.rc79541685@nixpkgs.nixlore.dev>
In-Reply-To: <18739.rc79403453@nixpkgs.nixlore.dev>
References: <18739@nixpkgs.nixlore.dev> <18739.rc79403453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18739#discussion_r79541685
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -18,44 +18,46 @@ let ccache = stdenv.mkDerivation rec {
> [...]
>        passthru = {
> -        inherit (stdenv.cc) isClang;
> -        inherit (cc) isGNU;
> +        isClang = unwrappedCC.isClang or false;
> +        isGNU = unwrappedCC.isGNU or false;
>        };
> -      inherit (cc) lib;
> +      inherit (unwrappedCC) lib;

This must be for compatibility with other expressions:
https://github.com/NixOS/nixpkgs/blob/3f02cbbcaf18626e1f6a1824cfce142ad48ec614/pkgs/development/compilers/llvm/3.8/clang/default.nix#L44
https://github.com/NixOS/nixpkgs/blob/3f02cbbcaf18626e1f6a1824cfce142ad48ec614/pkgs/development/misc/amdapp-sdk/default.nix#L90
