From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: fix build with non-default OCaml
Date: Fri, 09 Nov 2018 09:34:51 +0000
Message-ID: <49921.rc232190184@nixpkgs.nixlore.dev>
In-Reply-To: <49921.rc232185837@nixpkgs.nixlore.dev>
References: <49921@nixpkgs.nixlore.dev> <49921.rc232185837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49921#discussion_r232190184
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

Also, there is no reason why the compiler used to build the build system would need to be the same as the compiler used to build the software.

Maybe we should think more about cross-compilation.
