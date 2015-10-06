From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocaml compiler suite executables fail to load unix.cma
Date: Tue, 06 Oct 2015 21:49:00 +0000
Message-ID: <10265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10265
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error when trying to load unix.cma in either ocaml, camlp5, or camlp5o, both in 15.09 and unstable:
```
ocaml unix.cma
Error while loading "/nix/store/9s1lxw0szc8vi1zn9igpli7drqxbj7mp-ocaml-4.01.0/lib/ocaml/unix.cma": error loading shared library: /nix/store/g9savnaxaya238lfgcbb0ziidywpyich-ocaml-4.02.1/lib/ocaml/stublibs/dllunix.so: /nix/store/g9savnaxaya238lfgcbb0ziidywpyich-ocaml-4.02.1/lib/ocaml/stublibs/dllunix.so: undefined symbol: caml_strdup.
```
```
camlp5 -I /nix/store/9s1lxw0szc8vi1zn9igpli7drqxbj7mp-ocaml-4.01.0/lib/ocaml/ unix.cma
Error while loading "/nix/store/9s1lxw0szc8vi1zn9igpli7drqxbj7mp-ocaml-4.01.0/lib/ocaml/unix.cma": error loading shared library: /nix/store/g9savnaxaya238lfgcbb0ziidywpyich-ocaml-4.02.1/lib/ocaml/stublibs/dllunix.so: /nix/store/g9savnaxaya238lfgcbb0ziidywpyich-ocaml-4.02.1/lib/ocaml/stublibs/dllunix.so: undefined symbol: caml_strdup.
```
I don't know why it tries to pull dllunix.so from ocaml-4.02.1, and apparently it gets confused with the newly-introduced caml_strdup (introduced in 4.02).

Here is the environment I am trying to run from:
```
with import <nixpkgs> {}; {
  env = stdenv.mkDerivation {
    name = "plugin";
    buildInputs = [ coqPackages_8_5.coq ocaml ocamlPackages.camlp5_6_strict ];
  };
}
```
Paging in @vbgl maybe?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10265
