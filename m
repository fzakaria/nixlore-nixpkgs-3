From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fenics: Fix and update
Date: Thu, 12 Mar 2020 01:11:23 +0000
Message-ID: <82356.rc391353396@nixpkgs.nixlore.dev>
In-Reply-To: <82356.patch.969cad37795b@nixpkgs.nixlore.dev>
References: <82356@nixpkgs.nixlore.dev> <82356.patch.969cad37795b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82356#discussion_r391353396
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/fenics/default.nix b/pkgs/development/libraries/science/math/fenics/default.nix
> @@ -111,66 +141,117 @@ let
> [...]
>        homepage = https://fenicsproject.org/;
> -      platforms = stdenv.lib.platforms.all;
>        license = stdenv.lib.licenses.lgpl3;
>      };
>    };
> +  python-dolfin = pythonPackages.buildPythonPackage rec {
> +    pname = "dolfin";
> +    inherit version;

```suggestion
    inherit version;
    disabled = pythonPackages.isPy27;
```
