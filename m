From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mdx: init at 1.4.0; ocamlPackages.printbox: init at 0.2
Date: Wed, 19 Jun 2019 06:26:30 +0000
Message-ID: <63446.rc295137861@nixpkgs.nixlore.dev>
In-Reply-To: <63446.patch.a6fd6642460c@nixpkgs.nixlore.dev>
References: <63446@nixpkgs.nixlore.dev> <63446.patch.a6fd6642460c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63446#discussion_r295137861
X-GitHub-Login: vbgl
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

`astring`, `fmt`, `logs`, `ocaml-migrate-parsetree` and `re` should be propagated.

Well, I’m not sure: this depends if you want to use the binary (`ocaml-mdx`) or the library. This kind of fine grained control might be achieved through a multiple-outputs derivation. But its probably not worth the trouble…

Thus, keeping them not propagated is probably best.
