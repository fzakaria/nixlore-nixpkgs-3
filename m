From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc: package build troubles
Date: Tue, 21 Nov 2017 12:49:10 +0000
Message-ID: <31896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31896
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I try to build [parity](https://github.com/airalab/airalab-channels/blob/nixos-unstable/pkgs/applications/altcoins/parity/beta.nix) package with latest rust & cargo but have troubles in build stage:

```
building path(s) ‘/nix/store/7f6pm324bwnq69lwmq8m19cm43cbimgv-parity-1.8.3’
unpacking sources
unpacking source archive /nix/store/kr5andf56d7ishrzl2520c2bz5vf9jb8-source
source root is source
patching sources
configuring
building
Running cargo build --release
error: failed to load source for a dependency on `serde_derive`

Caused by:
  Unable to update registry https://github.com/rust-lang/crates.io-index

Caused by:
  failed to update replaced source `registry https://github.com/rust-lang/crates.io-index`

Caused by:
  failed to decode `.cargo-checksum.json` of bn v0.4.4

Caused by:
  invalid type: unit value, expected a string at line 1 column 1899
builder for ‘/nix/store/b3579h9x9pc4akz7798hyb9339ra0617-parity-1.8.3.drv’ failed with exit code 101
error: build of ‘/nix/store/b3579h9x9pc4akz7798hyb9339ra0617-parity-1.8.3.drv’ failed
```

In my opinion vendorizing stage is broken cause [my port](https://github.com/airalab/airalab-channels/commit/39efddbc1bcf44b2f1f1b85eb840f7767d2418a8) to latest rust & cargo version works.

### Steps to reproduce

```bash
$ git clone https://github.com/airalab/airalab-channels
$ cd airalab-channels
$ nix-build -A parity-beta
```

## Technical details

 - system: `"x86_64-linux"`                                                                                                            
 - host os: `Linux 4.9.61, NixOS, 18.03pre120540.b8f7027360 (Impala)`                                                                  
 - multi-user?: `yes`                                                                                                                  
 - sandbox: `no`                                                                                                                       
 - version: `nix-env (Nix) 1.11.15`                                                                                                    
 - channels(root): `"nixos-18.03pre120540.b8f7027360"`                                                                                 
 - channels(akru): `"aira"`                                                                                                            
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31896
