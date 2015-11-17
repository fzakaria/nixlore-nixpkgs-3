From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages documentation recursive dependency example simplification
Date: Tue, 17 Nov 2015 19:16:08 +0000
Message-ID: <11101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11101
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example seems to be overly complicated. So is the `super` argument shadowed once and the outer `self` is not even used.

``` nix
# old
  {
    packageOverrides = super: let self = super.pkgs; in
    {
      haskellPackages = super.haskellPackages.override {
        overrides = self: super: {
          foo = self.callPackage ../src/foo {};
          bar = self.callPackage ../src/bar {};
        };
      };
    };
  }

# new
  {
    packageOverrides = oldPkgs:
    {
      haskellPackages = oldPkgs.haskellPackages.override {
        overrides = self: super: {
          foo = self.callPackage ../src/foo {};
          bar = self.callPackage ../src/bar {};
        };
      };
    };
  }
```

@peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11101
