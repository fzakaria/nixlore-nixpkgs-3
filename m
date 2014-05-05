From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildLocalCabal: allow drvArgs in buildLocalCabalWithArgs
Date: Mon, 05 May 2014 20:41:16 +0000
Message-ID: <2529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2529
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows to write neat expressions like (as we're still generating an expression
string):

```
{
 build = haskellPackages.buildLocalCabalWithArgs {
   inherit src name;
   drvArgs = {
     jailbreak = false;
     doCheck = false;
   };
 };
}
```

without resorting to weird kung-fu like darcs does:

```
darcs = haskellPackages.darcs.override {
 # A variant of the Darcs derivation that containts only the
 # executable and
 # thus has no dependencies on other Haskell packages.
 cabal = { mkDerivation = x: rec { final = haskellPackages.cabal.mkDerivation
(self: (x final) // {
           isLibrary = false;
           configureFlags = "-f-library"; }); }.final;
         };
};
```

While here, move the `jailbreak = true;` as the default `drvArgs` option.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2529
base-commit: 7c2c5987d1d0a3b574b81e9659f5194a8835898c
