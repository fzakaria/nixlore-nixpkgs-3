From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sat, 04 Aug 2018 10:38:25 +0000
Message-ID: <44446.rc207705685@nixpkgs.nixlore.dev>
In-Reply-To: <44446.patch.f428ac60ebdd@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.patch.f428ac60ebdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207705685
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/asciinema/default.nix b/pkgs/tools/misc/asciinema/default.nix
> @@ -1,13 +1,11 @@
>  { lib, python3Packages, fetchFromGitHub, glibcLocales }:
>  
> -let
> -  pythonPackages = python3Packages;
> -in pythonPackages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {
>    name = "asciinema-${version}";

`pname`
