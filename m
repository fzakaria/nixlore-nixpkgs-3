From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lablgtk3: 3.0.beta3 -> 3.0.beta4
Date: Fri, 22 Feb 2019 12:12:31 +0000
Message-ID: <56187.rc259317163@nixpkgs.nixlore.dev>
In-Reply-To: <56187.patch.7db83d55a31c@nixpkgs.nixlore.dev>
References: <56187@nixpkgs.nixlore.dev> <56187.patch.7db83d55a31c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56187#discussion_r259317163
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lablgtk3/default.nix b/pkgs/development/ocaml-modules/lablgtk3/default.nix
> @@ -1,27 +1,38 @@
> [...]
>  
> -if !stdenv.lib.versionAtLeast ocaml.version "4.05"
> +if !lib.versionAtLeast ocaml.version "4.05"
>  then throw "lablgtk3 is not available for OCaml ${ocaml.version}"
>  else
>  
> +# This package uses the dune.configurator library
> +# It thus needs said library to be compiled with this OCaml compiler

If this is a common need, we should definitely consider writing a wrapper for this or, at least, document it properly in the OCaml section of the nixpkgs doc. But honestly, my preferred solution is still to just move `dune` to `ocamlPackages` and be done with it.
