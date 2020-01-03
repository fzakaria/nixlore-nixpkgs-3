From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add many new pythonPackages
Date: Fri, 03 Jan 2020 18:51:49 +0000
Message-ID: <76631.rc362919785@nixpkgs.nixlore.dev>
In-Reply-To: <76631.rc362914557@nixpkgs.nixlore.dev>
References: <76631@nixpkgs.nixlore.dev> <76631.rc362914557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76631#discussion_r362919785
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

Yeah, seems like 'mysql-connector-python' is only being used as optional dependency for 'peewee', should I remove it? (in this PR, in another PR?)
