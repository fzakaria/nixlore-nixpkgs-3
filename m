From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: fix build with non-default OCaml
Date: Fri, 09 Nov 2018 09:19:29 +0000
Message-ID: <49921.rc232185837@nixpkgs.nixlore.dev>
In-Reply-To: <49921.patch.6ec1f0aacde9@nixpkgs.nixlore.dev>
References: <49921@nixpkgs.nixlore.dev> <49921.patch.6ec1f0aacde9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49921#discussion_r232185837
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

So this is the fix, isn't it? Can you add a comment explaining how this is necessary that dune is built with the exact same version of OCaml and findlib? In the past, you told me that `dune` was not part of `ocamlPackages` because it was an independent tool but in the end, if it had been part of `ocamlPackages` none of this fix would have been necessary.
