From: "rbasso" <rbasso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idris: Error building package - "addEnvHooks: command not found"
Date: Sat, 13 Jan 2018 03:32:59 +0000
Message-ID: <33820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33820
X-GitHub-Login: rbasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cannot build `idris` anymore.

### Steps to reproduce
```
> nix-env -f "<nixpkgs>" -iA idris
replacing old ‘idris-1.1.1’
installing ‘idris-1.2.0’
these derivations will be built:
  /nix/store/zn9kyyw32k09b70czrx4dwgy88hhhnb8-prelude-1.2.0.drv
  /nix/store/rb3v57ygmsiilgqq45ibzjpcvpy9bc26-base-1.2.0.drv
  /nix/store/x9jky7dw51g3wdgmk9hllma2dksjfv8z-idris-1.2.0.drv
building path(s) ‘/nix/store/l6swfs3dmb4h6sgv0rfhiglxilp0bhbk-prelude-1.2.0’
/nix/store/x4085dqn2v1psvkiww5wn69wnvxd7niq-stdenv/setup: line 114: addEnvHooks: command not found
builder for ‘/nix/store/zn9kyyw32k09b70czrx4dwgy88hhhnb8-prelude-1.2.0.drv’ failed with exit code 127
cannot build derivation ‘/nix/store/rb3v57ygmsiilgqq45ibzjpcvpy9bc26-base-1.2.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/x9jky7dw51g3wdgmk9hllma2dksjfv8z-idris-1.2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/x9jky7dw51g3wdgmk9hllma2dksjfv8z-idris-1.2.0.drv’ failed
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.13, NixOS, 18.03.git.d982c61 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `""`
 - channels(user): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33820
