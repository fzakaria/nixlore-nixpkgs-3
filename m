From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add many new pythonPackages
Date: Fri, 03 Jan 2020 18:38:42 +0000
Message-ID: <76631.rc362915558@nixpkgs.nixlore.dev>
In-Reply-To: <76631.rc362914557@nixpkgs.nixlore.dev>
References: <76631@nixpkgs.nixlore.dev> <76631.rc362914557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76631#discussion_r362915558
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

Please read the commit message, you'll get more context about the change

I'm not replacing by a deprecating version, just moving the original package to its correct location, (by inner workings of git it seems like an edit, but is a move)
```
commit 95c2389b69efed5beac9f55d2c75c7b8b418f770 (HEAD -> pythonPackages, origin/pythonPackages)
Author: Kevin Amado <kamadorueda@gmail.com>
Date:   Sat Dec 28 04:14:33 2019 -0500

    pythonPackages.mysql-connector: init at 2.2.9
    
    - There was another package called 'mysql-connector-python' that
      was using the name 'mysql-connector'
    - This is a mistake, and is fixed in this commit.
      I renamed the old 'mysql-connector' to its real name on PyPi
      'mysql-connector-python', and I created a new package
      called 'mysql-connector' (real name on PyPi)
    - References were adjusted accordingly
```
