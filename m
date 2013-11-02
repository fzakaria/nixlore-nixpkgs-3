From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithPackages fails due to 094edba
Date: Sat, 02 Nov 2013 13:50:47 +0000
Message-ID: <1161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1161
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this in my system environment:

```
      (haskellPackages.ghcWithPackages (self : with self;
        [ xmonad xmonadContrib xmonadExtras
          haskellPlatform diagrams diagramsCairo pipes criterion ] ))
```

When I revert @peti's commit 094edba, it works fine, but with that commit nixos-rebuild fails:

```
building path(s) `/nix/store/lcrvwna97v9gc17yx29wd0hssk3026h7-etc-file'
building path(s) `/nix/store/lyqf2j52zmyypc02k05n7wq024v2vpac-issue'
building path(s) `/nix/store/cm1a6hncy2spn06iz8x9ykbgsay20m4m-haskell-env-ghc-7.6.3'
building path(s) `/nix/store/1vyis990azzvjm49q28w8yq4ab8vhq62-nixos-version'
building path(s) `/nix/store/lxvfajqbnxij7dqw1gz0iqzlgvdd60i0-options-db.xml'
building /nix/store/lcrvwna97v9gc17yx29wd0hssk3026h7-etc-file
building /nix/store/lyqf2j52zmyypc02k05n7wq024v2vpac-issue
building /nix/store/cm1a6hncy2spn06iz8x9ykbgsay20m4m-haskell-env-ghc-7.6.3
building /nix/store/lxvfajqbnxij7dqw1gz0iqzlgvdd60i0-options-db.xml
collision between `/nix/store/p01hdsfn3hhkwynwa32zi2y01sch2pa7-ghc-7.6.3/bin/ghc-pkg-7.6.3' and `/nix/store/8jahygmb98mpxzziwf3facnp3z3v1m2h-ghc-7.6.3-wrapper/bin/ghc-pkg-7.6.3' at /nix/store/9z6d76pz8rr7gci2n3igh5dqi7ac5xqj-builder.pl line 72.
builder for `/nix/store/rv3p6vymb5g8a6ch4138jg18x5ir8lss-haskell-env-ghc-7.6.3.drv' failed with exit code 2
cannot build derivation `/nix/store/dac3f98v5a772srads3vxl4sfsis7mzf-system-path.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/j9d3irlydm4z3ylaqbnnvwwfhp1kqpli-nixos-14.02pre-e549f3d.drv': 1 dependencies couldn't be built
error: build of `/nix/store/j9d3irlydm4z3ylaqbnnvwwfhp1kqpli-nixos-14.02pre-e549f3d.drv' failed
Command exited with non-zero status 100
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1161
