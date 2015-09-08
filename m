From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install dependent-map Haskell package with GHCJS
Date: Tue, 08 Sep 2015 23:55:18 +0000
Message-ID: <9734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9734
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install it directly (or having it automatically installed as a dependency of another package) fails:
```
$ nix-env -f "<nixpkgs>" -i -A haskell.packages.ghcjs.dependent-map
installing ‘dependent-map-0.2.0.1’
these derivations will be built:
  /nix/store/6y9va3srxp9zfrznwr28l5dmkdib273d-dependent-map-0.2.0.1.drv
...
all.js: dependent-map.cabal:42: 'then' branch of 'if' is empty
builder for ‘/nix/store/6y9va3srxp9zfrznwr28l5dmkdib273d-dependent-map-0.2.0.1.drv’ failed with exit code 1
error: build of ‘/nix/store/6y9va3srxp9zfrznwr28l5dmkdib273d-dependent-map-0.2.0.1.drv’ failed
```
However, the following _does_ appear to work:
```
$ cabal2nix cabal://dependent-map --shell > default.nix
$ nix-build --argstr compiler ghcjs
these derivations will be built:
  /nix/store/1054fmncqvkqw6rjmm9nikcv2b0l15ik-dependent-map-0.2.0.1.tar.gz.drv
  /nix/store/gfr9z5d223r4pz74dpc0a1pf8if73i8d-dependent-map-0.2.0.1.drv
building path(s) ‘/nix/store/sazlic7vrypld9j1jdlm741wh8izbbc2-dependent-map-0.2.0.1.tar.gz’
...
/nix/store/4v7phidpkdly70f1jvgb3cic0zs4h05v-dependent-map-0.2.0.1
$ ls -l
total 8
-rw-rw-r-- 1 mayhewluke mayhewluke 807 Sep  8 17:17 default.nix
lrwxrwxrwx 1 mayhewluke mayhewluke  65 Sep  8 17:41 result -> /nix/store/4v7phidpkdly70f1jvgb3cic0zs4h05v-dependent-map-0.2.0.1
```
This is on a fresh install of Nix, though prior to this I was using Haskell without Nix, so I do have non-Nix versions of cabal etc. on my path (although I don't have any GHCJS tools outside of Nix).

I notice that each of these ways of installing the package results in a different hash, so presumably there is something different going on in the build, but I don't know enough about Nix to know what's going wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9734
