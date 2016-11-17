From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.alcotest: 0.4.5 -> 0.7.2
Date: Thu, 17 Nov 2016 20:05:59 +0000
Message-ID: <20404.rc88535493@nixpkgs.nixlore.dev>
In-Reply-To: <20404.rc87835925@nixpkgs.nixlore.dev>
References: <20404@nixpkgs.nixlore.dev> <20404.rc87835925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20404#discussion_r88535493
X-GitHub-Login: sternenseemann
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

That is a good point, `opam-installer` does not necessarily need it, and `buildOcaml` should know the library name as the `name` attribute is the name without version and ocaml-prefix.

So I guess it could work?
