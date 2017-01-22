From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sun, 22 Jan 2017 13:09:05 +0000
Message-ID: <21822.rc97222195@nixpkgs.nixlore.dev>
In-Reply-To: <21822.rc97219431@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev> <21822.rc97219431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#discussion_r97222195
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/HEAD.nix b/pkgs/applications/science/logic/coq/HEAD.nix
> @@ -1,31 +1,34 @@
> [...]
>  in
>  
>  stdenv.mkDerivation {
>    name = "coq-${version}";
>  
>    inherit coq-version;
> -  inherit ocaml camlp5;
> +  inherit ocaml findlib lablgtk camlp5;

This change adds two attributes to the argument of `mkDerivation` these two attributes are never used. So I wonder why you define them.

The `ocaml` and `camlp5` attributes are not used it this derivation but in some Coq libraries that define OCaml plugins: they have to be compiled with the same version of the OCaml compiler that is used to compile Coq itself. That’s why these attributes “remember” with which OCaml/camlp5 Coq is compiled.

BTW, what do you call “casted”?
