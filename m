From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixes several broken python packages for python-unstable
Date: Sun, 24 Feb 2019 22:48:56 +0000
Message-ID: <56312.rc259645707@nixpkgs.nixlore.dev>
In-Reply-To: <56312.patch.8c0516e11340@nixpkgs.nixlore.dev>
References: <56312@nixpkgs.nixlore.dev> <56312.patch.8c0516e11340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56312#discussion_r259645707
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pint/default.nix b/pkgs/development/python-modules/pint/default.nix
> @@ -1,21 +1,26 @@
> [...]
>  , fetchPypi
> +, isPy27
> +, funcsigs
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "pint";
> +  pname = "Pint";

```suggestion
  pname = "pint";
```
Put the line inside `fetchPypi` instead.
