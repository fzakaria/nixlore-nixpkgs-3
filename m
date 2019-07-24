From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3.1 -> 9.4.0
Date: Wed, 24 Jul 2019 06:34:20 +0000
Message-ID: <65294.rc306646660@nixpkgs.nixlore.dev>
In-Reply-To: <65294.patch.a4520359e359@nixpkgs.nixlore.dev>
References: <65294@nixpkgs.nixlore.dev> <65294.patch.a4520359e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65294#discussion_r306646660
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,64 +1,47 @@
> [...]
> -        };
> -      });
> -    };
> -  }).pkgs;
> -in
> +{ stdenv, lib, fetchFromGitHub, python2Packages, gettext }:
>  python2Packages.buildPythonApplication rec {
>    pname = "LinkChecker";

```suggestion
  pname = "linkchecker";
```

nixpkgs manual says derivation names should be lower cased.
