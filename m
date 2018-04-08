From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlify: fix build with OCaml 4.06
Date: Sun, 08 Apr 2018 13:08:52 +0000
Message-ID: <38373.c379549339@nixpkgs.nixlore.dev>
In-Reply-To: <38373@nixpkgs.nixlore.dev>
References: <38373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38373#issuecomment-379549339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38373&attempt_id=a999a488-7089-4dec-8d95-8053dcc0c50e)

Attempted: ocamlPackages.ocamlify

Partial log (click to expand)
```
ocamlfind ocamlopt -c -I src -o src/ocamlify.cmx src/ocamlify.ml
ocamlfind ocamlopt -linkpkg -I src src/ocamlify.cmx -o src/ocamlify.native
W: Cannot get variable ext_objW: Cannot get variable ext_libW: Cannot get variable ext_dll@nix { "action": "setPhase", "phase": "installPhase" }
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ibr3mbqd3lj4ps53za2y1n2fv5a7hri7-ocamlify-0.0.2
shrinking /nix/store/ibr3mbqd3lj4ps53za2y1n2fv5a7hri7-ocamlify-0.0.2/bin/ocamlify
patching script interpreter paths in /nix/store/ibr3mbqd3lj4ps53za2y1n2fv5a7hri7-ocamlify-0.0.2
checking for references to /build in /nix/store/ibr3mbqd3lj4ps53za2y1n2fv5a7hri7-ocamlify-0.0.2...
/nix/store/ibr3mbqd3lj4ps53za2y1n2fv5a7hri7-ocamlify-0.0.2
```
