From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dejavu-fonts failing to build when cross-compiling
Date: Thu, 09 May 2019 21:04:45 +0000
Message-ID: <61212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61212
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Dejavu-fonts failing to build when cross-compiling

Seems to be related to (but distinct from) https://github.com/NixOS/nixpkgs/issues/32909

Buildlog: https://gist.github.com/Synthetica9/f5b3345a784b558c2ef47d43aefe588e

### Steps to reproduce


Minimal failing example:

```nix
let
  commit = "8e1852ac7e7827f740555f669b1551f814f3b2cc";
  repo = builtins.fetchTarball "https://github.com/nixos/Nixpkgs/archive/${commit}.tar.gz";
  pkgs = import repo {
    crossSystem = {
      config = "armv7l-unknown-linux-gnueabi";
    };
  };
in pkgs.dejavu_fonts
```

Build with `nix-build dejavunocrosscompile.nix`


## Technical details

Don't think this is relevant, but:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.40, NixOS, 19.09pre-git (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03pre167877.4a200fbbf0a"`
 - channels(synthetica): `"nixos-19.03pre162590.562b7a7702c"`
 - nixpkgs: `/nix/store/96izcwffci82k01pq3g0g1pw67aybj2l-nixos-unstable-small-2019-05-05-1e8cf45`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61212
