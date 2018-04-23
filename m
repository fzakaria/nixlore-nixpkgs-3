From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] Vdirsyncer update
Date: Mon, 23 Apr 2018 06:59:25 +0000
Message-ID: <39195.rc183291535@nixpkgs.nixlore.dev>
In-Reply-To: <39195.rc182997745@nixpkgs.nixlore.dev>
References: <39195@nixpkgs.nixlore.dev> <39195.rc182997745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39195#discussion_r183291535
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/milksnake/default.nix b/pkgs/development/python-modules/milksnake/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchurl, cffi }:
> +
> +buildPythonPackage rec {
> +  pname = "milksnake";
> +  version = "0.1.1";
> +
> +  src = fetchurl {

fetchPypi fails,maybe because it's a .zip and not a .tar.gz ? https://pypi.org/project/milksnake/#files
