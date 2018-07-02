From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix buildPythonPackage example
Date: Mon, 02 Jul 2018 14:11:14 +0000
Message-ID: <42866.rc199510294@nixpkgs.nixlore.dev>
In-Reply-To: <42866.patch.706b23097a25@nixpkgs.nixlore.dev>
References: <42866@nixpkgs.nixlore.dev> <42866.patch.706b23097a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42866#discussion_r199510294
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -436,7 +436,7 @@ Let's split the package definition from the environment definition.
>  We first create a function that builds `toolz` in `~/path/to/toolz/release.nix`
>  
>  ```nix
> -{ pkgs, buildPythonPackage }:
> +{ stdenv, pkgs, buildPythonPackage }:

You should be able to just use `lib` here.
