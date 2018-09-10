From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: building stackage-curator fails
Date: Mon, 10 Sep 2018 11:17:42 +0000
Message-ID: <46478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46478
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

fails with
```
Preprocessing library for stackage-curator-0.16.0.0..
Building library for stackage-curator-0.16.0.0..
[ 1 of 22] Compiling Stackage.Types   ( Stackage/Types.hs, dist/build/Stackage/Types.o )

Stackage/Types.hs:401:10: error:
    • No instance for (Semigroup SimpleDesc)
        arising from the superclasses of an instance declaration
    • In the instance declaration for ‘Monoid SimpleDesc’
    |
401 | instance Monoid SimpleDesc where
    |          ^^^^^^^^^^^^^^^^^
builder for '/nix/store/2ljfpa2ci5yp8s10s01g0x5bz7y5zvwa-stackage-curator-0.16.0.0.drv' failed with exit code 1
error: build of '/nix/store/2ljfpa2ci5yp8s10s01g0x5bz7y5zvwa-stackage-curator-0.16.0.0.drv' failed
```
(full [log](https://github.com/NixOS/nixpkgs/files/2366328/log.txt))

### Steps to reproduce
```
nix-build -A haskellPackages.stackage-curator '<nixpkgs>'
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-33-generic, Ubuntu, 16.04.5 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(matto): `"nixpkgs"`
 - nixpkgs: `/home/matto/.nix-defexpr/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46478
