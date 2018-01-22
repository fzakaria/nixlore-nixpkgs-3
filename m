From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages update: asn1ate and asn2quickder
Date: Mon, 22 Jan 2018 22:47:19 +0000
Message-ID: <34161.rc163092322@nixpkgs.nixlore.dev>
In-Reply-To: <34161.patch.4f53b7788979@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev> <34161.patch.4f53b7788979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161#discussion_r163092322
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/asn2quickder/default.nix b/pkgs/development/tools/asn2quickder/default.nix
> @@ -1,30 +1,22 @@
> -{ stdenv, fetchFromGitHub, python2Packages, makeWrapper }:
> +{ stdenv, fetchFromGitHub, python2Packages, makeWrapper, cmake }:
>  
> -stdenv.mkDerivation rec {
> +python2Packages.buildPythonPackage rec {

Better use `python2Packages.callPackage` and take `buildPythonPackage` as well as all dependencies as arguments.
