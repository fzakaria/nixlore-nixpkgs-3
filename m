From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lrcalc: rename from python3Packages.lrcalc-python, fix build
Date: Sun, 27 Dec 2026 18:37:31 +0000
Message-ID: <607362.rc5067860919@nixpkgs.nixlore.dev>
In-Reply-To: <607362.patch.277fd41e85dc@nixpkgs.nixlore.dev>
References: <607362@nixpkgs.nixlore.dev> <607362.patch.277fd41e85dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607362#discussion_r5067860919
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lrcalc/default.nix b/pkgs/development/python-modules/lrcalc/default.nix
> @@ -2,23 +2,25 @@
> [...]
> +    inherit (finalAttrs) version;
>      pname = "lrcalc";
>      hash = "sha256-46BQmu2kh7QSs5GlLoF8o2tcBjqDBeCf1U1TJZ3Wqqk=";
>    };
>  
>    nativeBuildInputs = [
> +    setuptools
>      cython

```suggestion
  build-system = [
    setuptools
    cython
  ];
  
  nativeBuildInputs = [
```
