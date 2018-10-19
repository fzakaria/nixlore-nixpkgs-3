From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: init at 20180726
Date: Fri, 19 Oct 2018 16:07:40 +0000
Message-ID: <48585.rc226700694@nixpkgs.nixlore.dev>
In-Reply-To: <48585.patch.1855814edf52@nixpkgs.nixlore.dev>
References: <48585@nixpkgs.nixlore.dev> <48585.patch.1855814edf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48585#discussion_r226700694
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/zmq/default.nix b/pkgs/development/ocaml-modules/zmq/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildPhase = "dune build -p zmq";
> +
> +  inherit (dune) installPhase;
> +
> +  meta = {
> +    description = "ZeroMQ bindings for OCaml";
> +    license = stdenv.lib.licenses.mit;
> +    inherit (src.meta) homepage;

please add a `platforms` attribute
