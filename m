From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: nix.binaryCachePublicKeys isn't validated
Date: Fri, 13 Apr 2018 16:48:26 +0000
Message-ID: <38909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38909
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The value of the `nix.binaryCachePublicKeys` isn't currently validated during system build. However, after you have switched to the invalid configuration `nix` refuses to run, making it impossible to revert without a rollback.

### Steps to reproduce

Add `nix.binaryCachePublicKeys = [ "hello world!" ];` to `configuration.nix`. Run `nixos-rebuild switch`; note how no error was thrown. Try running any `nix` command; note how it fails with,
```
error: cannot open connection to remote store 'daemon': public key is not valid
```

`nixos-rebuild switch --rollback` is necessary to revert.

Given this behavior, I would think that `nix.binaryCachePublicKeys` should be validated while building the system.

## Technical details
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.9.20, NixOS, 18.09.git.5945736 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.12pre5810_5d5b931f`
 - channels(root): `"nixos-18.09pre133719.8c2c82bf144, nixos-stable-17.09.3203.48b5d287a8b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38909
