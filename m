From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: Don't ignore old overrides
Date: Wed, 05 Jun 2019 21:44:07 +0000
Message-ID: <62742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62742
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevented `pkgs.haskell.packages.${compiler}` overlays from propagating
to `pkgs.haskellPackages`

E.g. if you use this overlay:
```nix
self: super: {
  haskell = super.haskell // {
    packages = super.haskell.packages // {
      ghc865 = super.haskell.packages.ghc865.override (old: {
        overrides = super.lib.composeExtensions (old.overrides or (hself: hsuper: {})) (hself: hsuper: {
          foobarbaz = "foobarbaz";
        });
      });
    };
  };
}
```

You now have access to `foobarbaz` through `pkgs.haskellPackages.foobarbaz` in addition to `pkgs.haskell.packages.ghc865.foobarbaz`.

Pinging @peti @r-ryantm @basvandijk @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62742
base-commit: 576ffb1f32267a022efc0976c4b95b85b4b5d16d
