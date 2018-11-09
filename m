From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: fix build with non-default OCaml
Date: Fri, 09 Nov 2018 13:25:14 +0000
Message-ID: <49921.rc232251403@nixpkgs.nixlore.dev>
In-Reply-To: <49921.rc232185837@nixpkgs.nixlore.dev>
References: <49921@nixpkgs.nixlore.dev> <49921.rc232185837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49921#discussion_r232251403
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/zmq/default.nix b/pkgs/development/ocaml-modules/zmq/default.nix
> @@ -1,9 +1,16 @@
> [...]
> -  pname = "zmq";
> -  version = "20180726";
> +if !stdenv.lib.versionAtLeast ocaml.version "4.03"
> +then throw "zmq is not available for OCaml ${ocaml.version}"
> +else
> +
> +let __dune = dune; in
> +let dune = __dune.override { ocamlPackages = { inherit ocaml findlib; }; };

>there is no reason why the compiler used to build the build system

There are two reasons:
- you do it here because it is needed to make this package compile
- dune was thought in the context of the OCaml ecosystem which is mostly managed through opam. This means that people install dune with opam in the same switch that they use to compile. Therefore, dune developers never have to consider a scenario where the OCaml version to compile dune was not the same than the one used to compile the considered project. Maybe that's why they build with OCaml versions as old as 4.02 (which doesn't make a lot of sense for such a rapidly evolving project). Maybe an issue should be raised about this on the dune repository.
