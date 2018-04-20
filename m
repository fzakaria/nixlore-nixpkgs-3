From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.4.0 -> 1.6.1
Date: Fri, 20 Apr 2018 13:39:22 +0000
Message-ID: <39236.rc183053013@nixpkgs.nixlore.dev>
In-Reply-To: <39236.patch.7808216f7b61@nixpkgs.nixlore.dev>
References: <39236@nixpkgs.nixlore.dev> <39236.patch.7808216f7b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39236#discussion_r183053013
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
> @@ -1,16 +1,18 @@
> -{ stdenv, pythonPackages, fetchurl, callPackage, nix }:
> +{ stdenv, pythonPackages, fetchurl, callPackage, nix, ronn }:
>  
>  pythonPackages.buildPythonApplication rec {
>    name = "${pname}-${version}";

Please drop this line. `name` is set automatically by `buildPython*`.
