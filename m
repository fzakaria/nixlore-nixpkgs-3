From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strangeness with the transformers Haskell attribute
Date: Wed, 30 Apr 2014 21:22:48 +0000
Message-ID: <2458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2458
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `haskell-packages.nix` I find this:

```
  transformers_0_2_2_0 = callPackage ../development/libraries/haskell/transformers/0.2.2.0.nix {};
  transformers_0_3_0_0 = if (pkgs.stdenv.lib.versionOlder ghc.version "7.7") then
     (callPackage ../development/libraries/haskell/transformers/0.3.0.0.nix {}) else null;
  transformers = self.transformers_0_3_0_0;
```

Does this mean there is no transformers library at all for 7.8.2?  This was getting in the way of my development, so I changed it to:

```
  transformers_0_2_2_0 = callPackage ../development/libraries/haskell/transformers/0.2.2.0.nix {};
  transformers_0_3_0_0 = callPackage ../development/libraries/haskell/transformers/0.3.0.0.nix {};
  transformers = self.transformers_0_3_0_0;
```

How is the existing code supposed to work?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2458
