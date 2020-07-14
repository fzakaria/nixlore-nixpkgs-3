From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.cohttp-async: init at 2.5.1
Date: Tue, 14 Jul 2020 17:28:52 +0000
Message-ID: <88886.rc454522622@nixpkgs.nixlore.dev>
In-Reply-To: <88886.rc452714657@nixpkgs.nixlore.dev>
References: <88886@nixpkgs.nixlore.dev> <88886.rc452714657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88886#discussion_r454522622
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.13.nix b/pkgs/development/ocaml-modules/janestreet/0.13.nix
> @@ -417,6 +418,14 @@ rec {
> [...]
>    };
>  
> +  async_ssl = janePackage {
> +    pname = "async_ssl";
> +    useDune2 = true;
> +    hash = "0z5dbiam5k7ipx9ph4r8nqv0a1ldx1ymxw3xjxgrdjda90lmwf2k";
> +    meta.description = "Async wrappers for SSL";
> +    propagatedBuildInputs = [ async ctypes dune-configurator openssl ];

Dependency types are documented in the [nixpkgs manual](https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies).

In `ocamlPackages` `buildInputs` contains packages that are *only* needed to build the package at hand: `dune-configurator` and `ppx_sexp_conv` for example are just needed to build a package, even only during build time (theoretically they'd belong in `nativeBuildInputs` I think, but I don't know how well `ocamlPackages` can be crosscompiled, I fear not at all).

`propagatedBuildInputs` contain dependencies that also packages that depend on the current package will need to build. This is the case for example, when package A exposes in its API a type of package B. Then a package C that only depends on package A will also need package B at compile time to build. Therefore package B is a propagated build input. I usually propagate all packages that are not obvious build time only dependencies, but I think it is not necessary if package B is only used internally (could be the case with `uri` in `cohttp-async`?), but I have never tested it myself.
