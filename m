From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bitstring: 2.1.1 -> 3.0.0
Date: Sat, 12 May 2018 23:03:19 +0000
Message-ID: <40034.c388589280@nixpkgs.nixlore.dev>
In-Reply-To: <40034@nixpkgs.nixlore.dev>
References: <40034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40034#issuecomment-388589280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40034&attempt_id=53e9ace6-a444-4579-a575-e8ba9818d84e)

Attempted: libbap, python27Packages.bap, python36Packages.bap

Partial log (click to expand)
```
findlib: [WARNING] Package sexplib has multiple definitions in /nix/store/5rhgh9551awns0rarchcgvakwgsk8zhl-ocaml4.05.0-sexplib-0.10.0/lib/ocaml/4.05.0/site-lib/sexplib/META, /nix/store/88qb16kxm171xfkm330phfg4m73gi871-ocaml4.05.0-sexplib-0.10.0/lib/ocaml/4.05.0/site-lib/sexplib/META
/nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0/bin/ocamlfind ocamlopt -c -g -annot -bin-annot -short-paths -I lib/bap_config -I lib/bap_bundle -I lib/monads -I lib/bap_future -I lib/bap_plugins -I lib/ogre -I lib/regular -I lib/graphlib -I lib/bap_types -I lib/bap_image -I lib/bap_disasm -I lib/bap_sema -I lib/bap -w +a-4-6-7-9-27-29-32..42-44-45-48-50-60 -pp 'ppx-jane -dump-ast -inline-test-drop' -predicates ppx_driver -package zarith -package uuidm -package uri -package unix -package ppx_jane -package ocamlgraph -package findlib -package fileutils -package dynlink -package core_kernel -package cmdliner -package camlzip -I lib/arm -I lib/bap -o lib/arm/arm_env.cmx lib/arm/arm_env.ml
+ /nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0/bin/ocamlfind ocamlopt -c -g -annot -bin-annot -short-paths -I lib/bap_config -I lib/bap_bundle -I lib/monads -I lib/bap_future -I lib/bap_plugins -I lib/ogre -I lib/regular -I lib/graphlib -I lib/bap_types -I lib/bap_image -I lib/bap_disasm -I lib/bap_sema -I lib/bap -w +a-4-6-7-9-27-29-32..42-44-45-48-50-60 -pp 'ppx-jane -dump-ast -inline-test-drop' -predicates ppx_driver -package zarith -package uuidm -package uri -package unix -package ppx_jane -package ocamlgraph -package findlib -package fileutils -package dynlink -package core_kernel -package cmdliner -package camlzip -I lib/arm -I lib/bap -o lib/arm/arm_env.cmx lib/arm/arm_env.ml
findlib: [WARNING] Package sexplib has multiple definitions in /nix/store/5rhgh9551awns0rarchcgvakwgsk8zhl-ocaml4.05.0-sexplib-0.10.0/lib/ocaml/4.05.0/site-lib/sexplib/META, /nix/store/88qb16kxm171xfkm330phfg4m73gi871-ocaml4.05.0-sexplib-0.10.0/lib/ocaml/4.05.0/site-lib/sexplib/META
/nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0/bin/ocamlfind ocamlopt -c -g -annot -bin-annot -short-paths -I lib/bap_config -I lib/bap_bundle -I lib/monads -I lib/bap_future -I lib/bap_plugins -I lib/ogre -I lib/regular -I lib/graphlib -I lib/bap_types -I lib/bap_image -I lib/bap_disasm -I lib/bap_sema -I lib/bap -w +a-4-6-7-9-27-29-32..42-44-45-48-50-60 -pp 'ppx-jane -dump-ast -inline-test-drop' -predicates ppx_driver -package zarith -package uuidm -package uri -package unix -package ppx_jane -package ocamlgraph -package findlib -package fileutils -package dynlink -package core_kernel -package cmdliner -package camlzip -I lib/arm -I lib/bap -o lib/arm/arm_cond.cmx lib/arm/arm_cond.ml
building of '/nix/store/h1r3mkvzxhzya96dzskgxcbfxv2mqwlb-ocaml-bap-1.4.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/vbwi9x7dy9c3s5ph900d8clx2s23lqsb-libbap-master-2018-03-01.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/psdzmhp5i9r0whiirrr1l6hfvrxq3ldp-python2.7-bap-1.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9cq7cgfy2rhhi30phnhk0mlj7ysg08rg-python3.6-bap-1.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9cq7cgfy2rhhi30phnhk0mlj7ysg08rg-python3.6-bap-1.3.1.drv', '/nix/store/psdzmhp5i9r0whiirrr1l6hfvrxq3ldp-python2.7-bap-1.3.1.drv', '/nix/store/vbwi9x7dy9c3s5ph900d8clx2s23lqsb-libbap-master-2018-03-01.drv' failed
```
