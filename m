From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add many new pythonPackages
Date: Fri, 03 Jan 2020 18:40:39 +0000
Message-ID: <76631.rc362916272@nixpkgs.nixlore.dev>
In-Reply-To: <76631.rc362914557@nixpkgs.nixlore.dev>
References: <76631@nixpkgs.nixlore.dev> <76631.rc362914557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76631#discussion_r362916272
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
> @@ -1,33 +1,25 @@
> [...]
> +{ buildPythonPackage
> +, fetchPypi
> +, lib
>  }:
>  
>  buildPythonPackage rec {
>    pname = "mysql-connector";
> -  version = "8.0.18";

looks like the `peewee` package needs to be updated, the only package i can find using the old package
```
[17:56:56] jon@jon-workstation ~/projects/nixpkgs (staging-next)
$ rg mysql-connector
pkgs/top-level/python-packages.nix
4177:  mysql-connector = callPackage ../development/python-modules/mysql-connector { };

pkgs/development/python-modules/peewee/default.nix
7:, withMysql ? false, mysql-connector
39:    ++ (lib.optional withMysql mysql-connector);
```
EDIT: it was altered within the same commit, LGTM
