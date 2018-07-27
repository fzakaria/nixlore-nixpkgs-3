From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack2nix build broken
Date: Fri, 27 Jul 2018 17:07:45 +0000
Message-ID: <44156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44156
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```bash
λ nix-build -A stack2nix

...

Building library for stack2nix-0.1.3.0..
[1 of 7] Compiling Paths_stack2nix  ( dist/build/autogen/Paths_stack2nix.hs, dist/build/Paths_stack2nix.o )
[2 of 7] Compiling Stack2nix.External.Util ( src/Stack2nix/External/Util.hs, dist/build/Stack2nix/External/Util.o )
[3 of 7] Compiling Stack2nix.External.Cabal2nix ( src/Stack2nix/External/Cabal2nix.hs, dist/build/Stack2nix/External/Cabal2nix.o )
[4 of 7] Compiling Stack2nix.External.VCS.Git ( src/Stack2nix/External/VCS/Git.hs, dist/build/Stack2nix/External/VCS/Git.o )
[5 of 7] Compiling Stack2nix.External.VCS ( src/Stack2nix/External/VCS.hs, dist/build/Stack2nix/External/VCS.o )
[6 of 7] Compiling Stack2nix.External ( src/Stack2nix/External.hs, dist/build/Stack2nix/External.o )
[7 of 7] Compiling Stack2nix        ( src/Stack2nix.hs, dist/build/Stack2nix.o )

src/Stack2nix.hs:37:48: error:
    Module ‘Nix.Parser’ does not export ‘parseNixString’
   |
37 |                                                parseNixString)
   |                                                ^^^^^^^^^^^^^^
builder for '/nix/store/7x6lanr52ac9dgl155x17yia0fl3sglk-stack2nix-0.1.3.0.drv' failed with exit code 1
error: build of '/nix/store/7x6lanr52ac9dgl155x17yia0fl3sglk-stack2nix-0.1.3.0.drv' failed
```


### Steps to reproduce

`nix-build -A stack2nix` or `nix-env -iA nixos.stack2nix`


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.10, NixOS, 18.09.git.3fd0316 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre145679.dae9cf6106d"`
 - channels(nequi): `"stable-18.03.132915.d6c6c7fcec6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

`master` @ 3fd03165aaa07cb10c81044174094fd9d8dc5b27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44156
