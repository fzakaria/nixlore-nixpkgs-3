From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stable: Derivation for python2 odfpy is broken
Date: Sat, 03 Feb 2018 18:10:20 +0000
Message-ID: <34561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34561
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The build of `nixpkgs.python27Packages.odfpy.x86_64-linux` on stable is as of now broken, as seen on hydra. https://hydra.nixos.org/jobset/nixos/release-17.09

This means, that I cannot install any environments which depend on this package.
This includes for example calibre or texlive.combined.scheme-full, which is quite a deal breaker.

I guess the problem might just go away by disabling tests in the package, but I am not sure.

### Steps to reproduce

`nix-env -iA nixos.python27Packages.odfpy`

fails.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
- system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2857.cee2f856766 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(maralorn): `""`
 - channels(root): `"unstable-18.03pre126508.8ecadc12502, nixos-17.09.2875.c2b668ee726"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34561
