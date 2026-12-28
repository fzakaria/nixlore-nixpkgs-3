From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyremctl: rename from remctl
Date: Mon, 28 Dec 2026 08:52:48 +0000
Message-ID: <608362.rc5072019604@nixpkgs.nixlore.dev>
In-Reply-To: <608362.patch.7b5e3c56e7c5@nixpkgs.nixlore.dev>
References: <608362@nixpkgs.nixlore.dev> <608362.patch.7b5e3c56e7c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608362#discussion_r5072019604
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228085248.pcX3HpXadvYsCWFCYG0ua8U5kfzzThTGaQJym_GN8-E@z>

> diff --git a/pkgs/development/python-modules/pyremctl/default.nix b/pkgs/development/python-modules/pyremctl/default.nix
> @@ -4,10 +4,11 @@
>  }:
>  
>  buildPythonPackage {
> +  pname = "pyremctl";
>    format = "setuptools";
> +
>    inherit (remctl-c)
>      meta

Just noticing, but this break `meta.position`!

Lets use:
```nix
  meta = {
    inherit (remctl-c.meta)
      description
      homepage
      license
      maintainers;
  };
```

This:

- removes `mainProgram` (not exposed in this derivation)
- fix position, name & product
