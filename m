From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coq_8_10 broken on darwin
Date: Tue, 06 Aug 2019 16:18:47 +0000
Message-ID: <66217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66217
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On nixpkgs-unstable (and I believe current master), `coq_8_10` fails to build on darwin:

```shell
[...]
OCAMLC    ide/coqide_os_specific.mli
OCAMLOPT  ide/coqide_os_specific.ml
OCAMLOPT -o bin/coqide
ld: framework not found Cocoa
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
File "caml_startup", line 1:
Error: Error during linking
```

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `""`
 - channels(val): `"nixpkgs-19.09pre187222.002b853782e"`
 - nixpkgs: `/Users/val/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66217
