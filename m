From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: fix build with non-default OCaml
Date: Wed, 05 Dec 2018 08:48:46 +0000
Message-ID: <49921.rc238974145@nixpkgs.nixlore.dev>
In-Reply-To: <49921.rc232185837@nixpkgs.nixlore.dev>
References: <49921@nixpkgs.nixlore.dev> <49921.rc232185837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49921#discussion_r238974145
X-GitHub-Login: vbgl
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

Both reasons are invalid:

 1. I do it here because the builder does not cover this case yet: we first need to build the build-system, and then run it to build the package. Since in the current state, both must be done in the same environment, there is only one version of OCaml available.

 2. Some people do use `opam` to do cross-compilation. In particular they manage to run `ppx` at build-time.
