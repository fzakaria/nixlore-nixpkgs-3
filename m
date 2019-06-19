From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mdx: init at 1.4.0; ocamlPackages.printbox: init at 0.2
Date: Wed, 19 Jun 2019 13:07:32 +0000
Message-ID: <63446.rc295286262@nixpkgs.nixlore.dev>
In-Reply-To: <63446.rc295137861@nixpkgs.nixlore.dev>
References: <63446@nixpkgs.nixlore.dev> <63446.rc295137861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63446#discussion_r295286262
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mdx/default.nix b/pkgs/development/ocaml-modules/mdx/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "realworldocaml";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0ljd00d261s2wf7cab086asqi39icf9zs4nylni6dldaqb027d4w";
> +  };
> +
> +  nativeBuildInputs = [ cppo ];
> +  buildInputs = [ astring cmdliner fmt logs ocaml-migrate-parsetree re ];

I have unsuccessfully looked for information on when a package has dependencies on OCaml libraries they should be put in `nativeBuildInputs`, `buildInputs`, `propagatedBuildInputs`, etc.

Maybe it is worth to add a note in the OCaml section of the nixpkgs manual making it clear that when the package is intended to be used as library, its dependencies on OCaml libraries should be propagated.
