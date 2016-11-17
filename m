From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.alcotest: 0.4.5 -> 0.7.2
Date: Thu, 17 Nov 2016 17:24:14 +0000
Message-ID: <20404.rc88502393@nixpkgs.nixlore.dev>
In-Reply-To: <20404.rc87835925@nixpkgs.nixlore.dev>
References: <20404@nixpkgs.nixlore.dev> <20404.rc87835925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20404#discussion_r88502393
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/fmt/default.nix b/pkgs/development/ocaml-modules/fmt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildInputs = [ ocaml findlib ocamlbuild opam topkg cmdliner ];
> +
> +  inherit (topkg) buildPhase;
> +
> +  createFindlibDestdir = true;
> +
> +  installPhase = ''

What do you mean by “cool”? Should derivations be cool? I don’t see how this `installPhase` value could be shared among several derivations as it explicitly mentions the library name (twice). It is true however that the common and recurring parts could be factorized away in a library for building OCaml derivations.
