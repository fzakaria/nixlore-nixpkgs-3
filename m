From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubber: 1.3 -> 1.4
Date: Sun, 01 Jan 2017 16:22:29 +0000
Message-ID: <21565.rc94286075@nixpkgs.nixlore.dev>
In-Reply-To: <21565.patch.b11264a28265@nixpkgs.nixlore.dev>
References: <21565@nixpkgs.nixlore.dev> <21565.patch.b11264a28265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21565#discussion_r94286075
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/rubber/default.nix b/pkgs/tools/typesetting/rubber/default.nix
> @@ -1,23 +1,34 @@
>  { fetchurl, stdenv, python2Packages, texinfo }:
>  
> -stdenv.mkDerivation rec {
> -  name = "rubber-1.3";
> +let
> +  pypkgs = python2Packages;

Please use either `python2Packages` or `pythonPackages` instead of a custom variable.
