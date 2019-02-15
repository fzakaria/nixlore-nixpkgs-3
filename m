From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't use `encoding-io` in `ghcWithPackages`
Date: Fri, 15 Feb 2019 20:57:33 +0000
Message-ID: <55854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55854
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

the version of `encoding-io` available in `nixpkgs` seems to depend on an outdated version of `base`

### Steps to reproduce
For example:

    nix-shell -p "pkgs.haskell.packages.ghc862.ghcWithPackages (pkgs: [pkgs.encoding-io])"

This will eventually fail with
```
[...]
Setup: Encountered missing dependencies:
base >=4.8 && <4.10

builder for '/nix/store/b6p75ns9ympbfr2bcrmwqp992ji5ibzz-encoding-io-0.0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/91x0ydjj4zjf39x2wr73c4zacga6jcvg-ghc-8.4.3-with-packages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/91x0ydjj4zjf39x2wr73c4zacga6jcvg-ghc-8.4.3-with-packages.drv' failed
```
## Technical details

I found this to work with `ghc802`, I haven't tried extensively, but all more modern versions of GHC that I have tried failed with the same issue

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 18.09.1363.b37872d4268 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(samuel): `""`
 - channels(root): `"nixos-18.09.1363.b37872d4268"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55854
