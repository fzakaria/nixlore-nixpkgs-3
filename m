From: "Shimuuar" <Shimuuar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clblas is not buildable
Date: Wed, 27 Mar 2019 09:44:49 +0000
Message-ID: <58427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58427
X-GitHub-Login: Shimuuar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

clblas is not buildable 

### Steps to reproduce

1. `nix-shell -p clblas` which will fail with obscure compile error

Build fails because of some incompatibility of gtest but if one uses vendored version build succeed without any problem. To do so one need to remove cmake's flag `-DUSE_SYSTEM_GTEST=ON` from derivations. So if one overrides clblas like this it builds fine:

```
    clblas = self.lib.overrideDerivation super.clblas (oldAttrs: {
      cmakeFlags = [];
    });
```

I only tested it on 18.09 but according to hydra 19.03 suffers from same problem

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.108, NixOS, 18.09.2394.2d656a97297 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"home-manager-18.09, nixos-18.09.2394.2d656a97297"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

P.S. I run into this issue while trying to install PyMC3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58427
