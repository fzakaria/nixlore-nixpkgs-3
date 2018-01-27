From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build example derivation from Nix pill article "working derivation"
Date: Sat, 27 Jan 2018 16:36:56 +0000
Message-ID: <34335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34335
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to reproduce the examples of the [Nix pill: working derivation](https://nixos.org/nixos/nix-pills/working-derivation.html) article on **MacOS**.

Unfortunately, the derivation `simple` does not work for me. I cannot build the simple binary neither using the REPL derivation, nor using `nix-build simple.nix`.

### Steps to reproduce

Follow [step 7.7 of the nix pill article](https://nixos.org/nixos/nix-pills/working-derivation.html#idm140737316267184):

create `simple.nix`:
```
with (import <nixpkgs> {});
derivation {
  name = "simple";
  builder = "${bash}/bin/bash";
  args = [ ./simple_builder.sh ];
  inherit gcc coreutils;
  src = ./simple.c;
  system = builtins.currentSystem;
}
```
then run `nix-build simple.nix`.

Error:
``` bash
$ nix-build simple.nix
these derivations will be built:
/nix/store/7rmkywmv7dw235rdb9kmxg3ladkhx9z8-simple.drv
building path(s) ‘/nix/store/lhicf1ap94n3v4aqrjzci3hziw33jx8j-simple’
/nix/store/yn7m3qnp0m3kf1acpjyxwqxzf3b40jf8-gcc-wrapper-6.4.0/bin/as: assembler (clang) not installed
builder for ‘/nix/store/7rmkywmv7dw235rdb9kmxg3ladkhx9z8-simple.drv’ failed with exit code 1
error: build of ‘/nix/store/7rmkywmv7dw235rdb9kmxg3ladkhx9z8-simple.drv’ failed
```
## Technical details

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the results.

Unfortunately, i cannot get that to work:
``` bash
$ nix-shell -p nix-info --run "nix-info -m"
error: undefined variable ‘nix-info’ at (string):1:66
(use ‘--show-trace’ to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34335
