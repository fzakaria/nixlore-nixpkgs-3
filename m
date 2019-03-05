From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Tue, 05 Mar 2019 01:34:28 +0000
Message-ID: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using a haskell library that has a dynamically linked C dependency, the dependency is not found by ghci.

### Steps to reproduce
Clone [this library](https://github.com/meditans/haskell-z3/tree/show-nix-shell-problem) which contains a functioning `default.nix` and `shell.nix`. Observe the behaviour:
```
$ nix-shell --run "cabal new-repl"         

Build profile: -w ghc-8.6.3 -O1
In order, the following will be built (use -v for more details):
 - z3-4.3 (lib) (ephemeral targets)
Preprocessing library for z3-4.3..
GHCi, version 8.6.3: http://www.haskell.org/ghc/  :? for help
<command line>: user specified .o/.so/.DLL could not be loaded (libz3.so: cannot open shared object file: No such file or directory)
Whilst trying to load:  (dynamic) z3
Additional directories searched: (none)
cabal: repl failed for z3-4.3.
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.104, NixOS, 19.09pre171582.26d8a8c0eb2 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(carlo): `""`
 - channels(root): `"nixos-19.09pre171582.26d8a8c0eb2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56860
