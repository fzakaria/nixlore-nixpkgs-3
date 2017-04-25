From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to pass crossSystem as an argument to nix-build
Date: Tue, 25 Apr 2017 19:27:53 +0000
Message-ID: <25215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25215
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to pass `--arg crossSystem something` has no effect on the build.

### Steps to reproduce

With `aarch64.nix` with contents:

```nix
let
  aarch64 = rec {
    config = "aarch64-linux-gnu";
    bigEndian = false;
    arch = "aarch64";
    withTLS = true;
    libc = "glibc";
    platform = (import ./lib/systems/platforms.nix).aarch64-multiplatform;
    inherit (platform) gcc;
    openssl.system = "linux-generic64";
  };

in

import ./default.nix {
  crossSystem = aarch64;
}
```

and `crosspkgs.nix` with contents:

```nix
rec {
  config = "aarch64-linux-gnu";
  bigEndian = false;
  arch = "aarch64";
  withTLS = true;
  libc = "glibc";
  platform = (import ./lib/systems/platforms.nix).aarch64-multiplatform;
  inherit (platform) gcc;
  openssl.system = "linux-generic64";
}
```

Observe that `nix-build aarch64.nix -A hello` produces the expected (cross compiled) `hello`.

Observe that `nix-build ./. --arg crossSystem 'import ./crosspkgs.nix' -A pkgs.hello` produces the unexpected native `hello` derivation.

## Technical details

- System: 17.03.945.5acb454e2a (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: 17.09pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25215
