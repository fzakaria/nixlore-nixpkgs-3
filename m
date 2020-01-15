From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Wed, 15 Jan 2020 19:40:07 +0000
Message-ID: <76349.rc367069417@nixpkgs.nixlore.dev>
In-Reply-To: <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r367069417
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -477,10 +516,64 @@ stdenv.mkDerivation ({
> [...]
> +        # TODO: is this still valid?
> +        "NIX_${ghcCommandCaps}_DOCDIR" = "${ghcEnv}/share/doc/ghc/html";
> +        "NIX_${ghcCommandCaps}_LIBDIR" = if ghc.isHaLVM or false
> +          then "${ghcEnv}/lib/HaLVM-${ghc.version}"
> +          else "${ghcEnv}/lib/${ghcCommand}-${ghc.version}";
> +      });
> +
> +  env = envFunc { };

```suggestion
    env = envFunc { };
```
