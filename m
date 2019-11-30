From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: reduce closure size, more robust runtime
Date: Sat, 30 Nov 2019 00:56:12 +0000
Message-ID: <74682.rc352259734@nixpkgs.nixlore.dev>
In-Reply-To: <74682.patch.aa2c03f1cefe@nixpkgs.nixlore.dev>
References: <74682@nixpkgs.nixlore.dev> <74682.patch.aa2c03f1cefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74682#discussion_r352259734
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -38,8 +38,8 @@ let
>      '';
>    };
>  
> -  generic = { version, sha256, binary, doCheck ? true }:
> -  let compiler = stdenv.mkDerivation rec {
> +  generic = ({ version, sha256, binary, doCheck ? true, extraBuildInputs ? [] }:
> +  lib.fix (compiler: stdenv.mkDerivation {

Do you have a reference to documentation for lib.fix?
