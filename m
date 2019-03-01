From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Fri, 01 Mar 2019 19:50:46 +0000
Message-ID: <56323.rc261736578@nixpkgs.nixlore.dev>
In-Reply-To: <56323.rc260928178@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.rc260928178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r261736578
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -1,72 +1,27 @@
> [...]
> +{ python3Packages, fetchurl }:
>  
> -let
> -  generic = { version, sha256, py ? python2 }: py.pkgs.buildPythonPackage rec {
> -    pname = "ansible";
> -    inherit version;
> +rec {
> +  ansible = python3Packages.toPythonApplication python3Packages.ansible;

Fixed
