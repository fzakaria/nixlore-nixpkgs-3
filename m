From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell packages lose theire "overrideScope" attribute after a normal "override"
Date: Sat, 23 May 2015 10:44:55 +0000
Message-ID: <7953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7953
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following override works fine:

```
hsemail = super.hsemail.overrideScope (self: super: { parsec = super.parsec; });
```

But if a "normal" override is added before the Haskell-specific-one

```
hsemail = (super.hsemail.override {}).overrideScope (self: super: { parsec = super.parsec; });
```

..., then evaluation fails:

> error: attribute ‘overrideScope’ missing, at "/home/simons/.nix-defexpr/pkgs/development/haskell-modules/configuration-common.nix":846:13

The reason is that the `overrideScope` attribute is added by our special `mkDerivation` function from Haskell NG, but `override` is a normal Nixpkgs mechanism that is unaware of this particular feature, i.e. the overridden version of the attribute returned by `override` no longer has `overrideScope`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7953
