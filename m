From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlify: fix build with OCaml 4.06
Date: Sun, 08 Apr 2018 13:08:50 +0000
Message-ID: <38373.c379549334@nixpkgs.nixlore.dev>
In-Reply-To: <38373@nixpkgs.nixlore.dev>
References: <38373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38373#issuecomment-379549334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38373&attempt_id=891ec3a9-886c-4694-9707-59a96d9e3846)

Attempted: ocamlPackages.ocamlify

Partial log (click to expand)
```
/nix/store/2qk3hpwwl6fkybsn7d4nnc9ij9120p57-ocaml-4.05.0/bin/ocamlopt.opt unix.cmxa -I /nix/store/w1lqvm6jbg59bk09hw5m83c4zngdaska-ocamlbuild-0.11.0/lib/ocaml/4.05.0/site-lib/ocamlbuild /nix/store/w1lqvm6jbg59bk09hw5m83c4zngdaska-ocamlbuild-0.11.0/lib/ocaml/4.05.0/site-lib/ocamlbuild/ocamlbuildlib.cmxa myocamlbuild.ml /nix/store/w1lqvm6jbg59bk09hw5m83c4zngdaska-ocamlbuild-0.11.0/lib/ocaml/4.05.0/site-lib/ocamlbuild/ocamlbuild.cmx -o myocamlbuild
ocamlfind ocamldep -modules src/ocamlify.ml > src/ocamlify.ml.depends
ocamlfind ocamlc -c -I src -o src/ocamlify.cmo src/ocamlify.ml
ocamlfind ocamlopt -c -I src -o src/ocamlify.cmx src/ocamlify.ml
ocamlfind ocamlopt -linkpkg -I src src/ocamlify.cmx -o src/ocamlify.native
W: Cannot get variable ext_objW: Cannot get variable ext_libW: Cannot get variable ext_dll@nix { "action": "setPhase", "phase": "installPhase" }
installing
post-installation fixup
patching script interpreter paths in /nix/store/hxdqhrl802v2k8i55xri92hsgfk084ad-ocamlify-0.0.2
/nix/store/hxdqhrl802v2k8i55xri92hsgfk084ad-ocamlify-0.0.2
```
