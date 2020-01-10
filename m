From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert patch: add "doc" to ghc wrapper
Date: Fri, 10 Jan 2020 14:25:00 +0000
Message-ID: <77442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77442
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#76842. This change breaks `ghcWithHoogle`:

~~~
$ nix-build --no-out-link -E 'with import <nixpkgs> {}; haskellPackages.ghcWithHoogle (pkgs: with pkgs; [aeson cabal-plan])'
these derivations will be built:
  /nix/store/hq66xwgclahnv7qlhqhqxd9n81fv8f5s-ghc-8.6.5-with-packages.drv
building '/nix/store/hq66xwgclahnv7qlhqhqxd9n81fv8f5s-ghc-8.6.5-with-packages.drv'...
collision between `/nix/store/ds8hl24am8gmgx1dlzy7fmpjymdw5q99-uuid-types-1.0.3-doc/share/doc/uuid-types-1.0.3/html/uuid-types.haddock' and `/nix/store/v7lspi47i8xf8wkgqww4k3d1ps871ajd-uuid-types-1.0.3-doc/share/doc/uuid-types-1.0.3/html/uuid-types.haddock'
builder for '/nix/store/hq66xwgclahnv7qlhqhqxd9n81fv8f5s-ghc-8.6.5-with-packages.drv' failed with exit code 255
~~~

Apparently, the change causes file conflicts that did not occur before.

Ping @matthewbauer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77442
base-commit: e639d3e844d7385e977d31387e82e437616f8c3f
