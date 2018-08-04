From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sat, 04 Aug 2018 22:52:27 +0000
Message-ID: <44446.rc207721467@nixpkgs.nixlore.dev>
In-Reply-To: <44446.rc207705685@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.rc207705685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207721467
X-GitHub-Login: rnhmjoj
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

Fixed.
