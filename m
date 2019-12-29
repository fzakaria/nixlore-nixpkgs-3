From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.conduit: 1.0.0 -> 1.4.0 and dependencies
Date: Sun, 29 Dec 2019 00:59:09 +0000
Message-ID: <74821.rc361820945@nixpkgs.nixlore.dev>
In-Reply-To: <74821.rc361782129@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev> <74821.rc361782129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821#discussion_r361820945
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/macaddr/default.nix b/pkgs/development/ocaml-modules/macaddr/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mirage";
> +    repo = "ocaml-ipaddr";
> +    rev = "v${version}";
> +    sha256 = "0g7wgfn06z7fhdk4hlblf7b5k2ws56z0l73gk7189p5wvrmbavvx";
> +  };
> +
> +  buildInputs = [ sexplib ];

Good catch, looks like it isn't - I don't quite remember what made me add it, but it was probably a misguided attempt to fix the following error, which I get if I `ppx_sexp_conv` isn't a dependency  
```
building '/nix/store/vm9lr1n0cj93iqc0xx5rl3plxlwnw9qp-ocaml4.07.1-macaddr-3.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/zljnp91y7ig1av99d3l0kiacpn39b3ab-v3.1.0.tar.gz
source root is ocaml-ipaddr-3.1.0
setting SOURCE_DATE_EPOCH to timestamp 1551633159 of file ocaml-ipaddr-3.1.0/macaddr.opam
patching sources
configuring
no configure script, doing nothing
building
File "lib/dune", line 22, characters 20-28:
22 |  (libraries macaddr sexplib0))
                         ^^^^^^^^
Error: Library "sexplib0" not found.
```
