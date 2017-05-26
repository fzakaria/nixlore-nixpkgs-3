From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages_latest: core_extended and pa_test broken under both 17.03 and unstable
Date: Fri, 26 May 2017 23:53:25 +0000
Message-ID: <26143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26143
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading to 17.03 core_extended and pa_test are both failing to build. Unstable demonstrates the same behavior. 

core_extended:
```
Command exited with code 2.
E: Failure("Command ''/nix/store/m0sgc0h40xsa17civl8v1v7nva3613ri-ocamlbuild-0.9.3/bin/ocamlbuild' src/libcore_extended_stubs.a src/dllcore_extended_stubs.so src/core_extended.cma src/core_extended.cmxa src/core_extended.a src/core_extended.cmxs selector/src/selector.cma selector/src/selector.cmxa selector/src/selector.a selector/src/selector.cmxs -use-ocamlfind -plugin-tags 'package(js-build-tools.ocamlbuild_goodies), package(ppx_driver.ocamlbuild)' -tag debug' terminated with error code 10")
make: *** [Makefile:16: build] Error 1
builder for ‘/nix/store/zjiv1k0dc5ikl5dav1l8mb1sm74b8rbc-ocaml-core_extended-113.33.03.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/8ylx790nbh32k12mhy4m66n181wdnh6f-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4scn9k3lyrn6q16za6cm2dhli4ylszcm-nixos-system-nixos-17.03.1203.58e227052d.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/4scn9k3lyrn6q16za6cm2dhli4ylszcm-nixos-system-nixos-17.03.1203.58e227052d.drv’ failed
```

pa_test:
```
File "lib/conv.ml", line 95, characters 12-25:
Warning 3: deprecated: String.create
Use Bytes.create instead.
File "lib/conv.ml", line 96, characters 24-43:
Warning 3: deprecated: String.set
Use Bytes.set instead.
File "lib/conv.ml", line 187, characters 30-34:
Error: This expression has type Obj.t but an expression was expected of type
         extension_constructor
Command exited with code 2.
+ ocamlfind ocamlopt unix.cmxa -I /nix/store/m0sgc0h40xsa17civl8v1v7nva3613ri-ocamlbuild-0.9.3/lib/ocaml/4.04.0/site-lib/ocamlbuild /nix/store/m0sgc0h40xsa17civl8v1v7nva3613ri-ocamlbuild-0.9.3/lib/ocaml/4.04.0/site-lib/ocamlbuild/ocamlbuildlib.cmxa -linkpkg myocamlbuild.ml /nix/store/m0sgc0h40xsa17civl8v1v7nva3613ri-ocamlbuild-0.9.3/lib/ocaml/4.04.0/site-lib/ocamlbuild/ocamlbuild.cmx -o myocamlbuild
File "myocamlbuild.ml", line 518, characters 43-62:
Warning 3: deprecated: Ocamlbuild_plugin.String.uncapitalize
Use String.uncapitalize_ascii instead.
File "myocamlbuild.ml", line 531, characters 51-70:
Warning 3: deprecated: Ocamlbuild_plugin.String.uncapitalize
Use String.uncapitalize_ascii instead.
E: Failure("Command ''/nix/store/m0sgc0h40xsa17civl8v1v7nva3613ri-ocamlbuild-0.9.3/bin/ocamlbuild' lib/sexplib.cma lib/sexplib.cmxa lib/sexplib.a lib/sexplib.cmxs num/lib/sexplib_num.cma num/lib/sexplib_num.cmxa num/lib/sexplib_num.a num/lib/sexplib_num.cmxs unix/lib/sexplib_unix.cma unix/lib/sexplib_unix.cmxa unix/lib/sexplib_unix.a unix/lib/sexplib_unix.cmxs syntax/pa_sexp_conv.cma syntax/pa_sexp_conv.cmxa syntax/pa_sexp_conv.a syntax/pa_sexp_conv.cmxs top/sexplib_top.cma top/sexplib_top.cmxa top/sexplib_top.a top/sexplib_top.cmxs -use-ocamlfind -tag debug' terminated with error code 10")
make: *** [Makefile:21: build] Error 1
builder for ‘/nix/store/i39k1lhmnmqw6c8gq77c3h7ddda7gzj3-ocaml-sexplib-112.24.01.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/lp9ifvhchjj78yl0j6x6zamdmkjawivd-ocaml-pa_test-112.24.00.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/v1mjdqcmylhw1pmnhnhczpgj062smdv5-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/nhcj2798i43fff6b30a2snvfzd86ky93-nixos-system-nixos-17.03.1203.58e227052d.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/nhcj2798i43fff6b30a2snvfzd86ky93-nixos-system-nixos-17.03.1203.58e227052d.drv’ failed
```
* System: NixOS-17.03 and NixOS-unstable
* Nix version: 1.11.8
* Nixpkgs version: 17.03.1203.58e227052d
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26143
