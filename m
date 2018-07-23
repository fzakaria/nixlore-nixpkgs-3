From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flow: 0.76.0 -> 0.77.0
Date: Mon, 23 Jul 2018 13:31:59 +0000
Message-ID: <44010.rc204401222@nixpkgs.nixlore.dev>
In-Reply-To: <44010.patch.f60241626e1c@nixpkgs.nixlore.dev>
References: <44010@nixpkgs.nixlore.dev> <44010.patch.f60241626e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44010#discussion_r204401222
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix b/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = [ ocaml findlib jbuilder ocaml-migrate-parsetree ];
> +
> +  buildPhase = "jbuilder build -p ppx_gen_rec";
> +
> +  inherit (jbuilder) installPhase;
> +
> +  createFindLibDestdir = true;

This line is not needed.
