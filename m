From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photon: 1.0.7 -> 1.3.0
Date: Wed, 01 May 2019 21:33:31 +0000
Message-ID: <60640.rc280224610@nixpkgs.nixlore.dev>
In-Reply-To: <60640.rc280215770@nixpkgs.nixlore.dev>
References: <60640@nixpkgs.nixlore.dev> <60640.rc280215770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60640#discussion_r280224610
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/photon/default.nix b/pkgs/tools/networking/photon/default.nix
> @@ -1,32 +1,27 @@
> -{ stdenv, pythonPackages, fetchurl, makeWrapper }:
> +{ stdenv, python3Packages, fetchFromGitHub, makeWrapper }:
>  
> -with pythonPackages;
> -buildPythonApplication rec {
> -  pname = "photon";
> -  version = "1.0.7";
> +python3Packages.buildPythonPackage rec {

And why can't you use `pythonPackages.buildPythonApplication`?
