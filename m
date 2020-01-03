From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add many new pythonPackages
Date: Fri, 03 Jan 2020 18:42:43 +0000
Message-ID: <76631.rc362916852@nixpkgs.nixlore.dev>
In-Reply-To: <76631.rc362914557@nixpkgs.nixlore.dev>
References: <76631@nixpkgs.nixlore.dev> <76631.rc362914557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76631#discussion_r362916852
X-GitHub-Login: kamadorueda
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

https://pypi.org/project/mysql-connector-python/ 8.0.18
https://pypi.org/project/mysql-connector/ 2.2.9

'mysql-connector-python'@PyPi was initially named 'mysql-connector' on nixpkgs, which is not ok because there is a **real** 'mysql-connector'@PyPi that should be called 'mysql-connector'@Nixpkgs to preserve an 'intuitive naming style'

The commit fixes that
