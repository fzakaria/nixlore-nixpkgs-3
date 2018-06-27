From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.ocp-index: 1.1.5 -> 1.1.6
Date: Wed, 27 Jun 2018 14:51:08 +0000
Message-ID: <42630.c400701244@nixpkgs.nixlore.dev>
In-Reply-To: <42630@nixpkgs.nixlore.dev>
References: <42630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42630#issuecomment-400701244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42630&attempt_id=68dd7d6d-84d7-44d1-aae6-119c4117211e)

Attempted: ocamlPackages.ocp-index, ocamlPackages.ocp-indent, ocamlPackages.ocp-build, ocaml-top

Partial log (click to expand)
```
(cd _build/default && /nix/store/bgjl5hg5jgx2s5shw32gjkwg2z894z46-ocaml-4.06.1/bin/ocamlopt.opt -w -40 -g -I src/.top.objs -I /nix/store/bgjl5hg5jgx2s5shw32gjkwg2z894z46-ocaml-4.06.1/lib/ocaml/threads -no-alias-deps -o src/.top.objs/tools.cmx -c -impl src/tools.ml)
File "src/tools.ml", line 95, characters 18-31:
Warning 3: deprecated: String.create
Use Bytes.create instead.
File "src/tools.ml", line 104, characters 16-17:
Error: This expression has type string -> 'a
       but an expression was expected of type bytes -> 'b
       Type string is not compatible with type bytes
builder for '/nix/store/j7a9jbb9h818xc0pbj7x0fr1wywh0z0l-ocaml-top-1.1.4.drv' failed with exit code 1
error: build of '/nix/store/j7a9jbb9h818xc0pbj7x0fr1wywh0z0l-ocaml-top-1.1.4.drv' failed
```
