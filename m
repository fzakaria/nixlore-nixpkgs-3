From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: attempting to install ocamlbuild via opam fails
Date: Sun, 15 Jul 2018 14:00:01 +0000
Message-ID: <43545.c405094051@nixpkgs.nixlore.dev>
In-Reply-To: <43545@nixpkgs.nixlore.dev>
References: <43545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43545#issuecomment-405094051
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce.

In a fresh NixOS vm, the following sequence of commands succeeds (note that `hello` is not required, but running in a Nix shell makes a few useful tools available: `cc`, `as`, `ar`…).

```
nix-env -iA nixos.opam
nix-env -iA nixos.unzip
nix-shell -p ocaml --run 'opam init'
eval `opam config env`
nix-shell -p ocaml --run 'opam switch 4.07.0'
eval `opam config env`
opam update
nix-shell -p hello --run 'opam install ocamlbuild'
```

Then `opam list` shows:

```
$ opam list
# Installed packages for 4.07.0:
base-bigarray    base  Bigarray library distributed with the OCaml compiler
base-threads     base  Threads library distributed with the OCaml compiler
base-unix        base  Unix library distributed with the OCaml compiler
ocamlbuild     0.12.0  OCamlbuild is a build system with builtin rules to easily build most OCaml pr
```

```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.03.132847.aec217852f2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132847.aec217852f2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
