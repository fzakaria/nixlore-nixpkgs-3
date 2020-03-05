From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.stack broken
Date: Thu, 05 Mar 2020 04:57:24 +0000
Message-ID: <81800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81800
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to contribute to https://discourse.nixos.org/t/call-to-action-for-updating-haskell-packages-after-bump-to-lts-15/6071.

Stack is broken because dependency pantry is marked broken.

When I try to build pantry (it takes years) I see that some patches failed to build:

```shell
[cody@nixos:~/nixpkgs]$ nix-build -A haskellPackages.pantry
these derivations will be built:
  /nix/store/jhvw6zghykmk08a971ldndqa015k6p35-pantry-0.3.0.0.drv
building '/nix/store/jhvw6zghykmk08a971ldndqa015k6p35-pantry-0.3.0.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/4aml49ghv9rdcc3r6q7pl9xfcxh8wl5d-ghc-8.8.2.
unpacking sources
unpacking source archive /nix/store/c9ldyxlvrbr5hn0806jj6zgpmrgb2qzy-pantry-0.3.0.0.tar.gz
source root is pantry-0.3.0.0
setting SOURCE_DATE_EPOCH to timestamp 1583230953 of file pantry-0.3.0.0/pantry.cabal
patching sources
applying patch /nix/store/sdpj7r7p163d24pk1dl0skqkvp88vwml-6.diff
patching file ChangeLog.md
Hunk #1 succeeded at 5 with fuzz 2 (offset 4 lines).
patching file src/Hackage/Security/Client/Repository/HttpLib/HttpClient.hs
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file src/Hackage/Security/Client/Repository/HttpLib/HttpClient.hs.rej
patching file src/Pantry.hs
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/Pantry.hs.rej
patching file src/Pantry/SQLite.hs
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/Pantry/SQLite.hs.rej
patching file src/Pantry/Storage.hs
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/Pantry/Storage.hs.rej
patching file src/Pantry/Tree.hs
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/Pantry/Tree.hs.rej
patching file src/Pantry/Types.hs
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
10 out of 10 hunks ignored -- saving rejects to file src/Pantry/Types.hs.rej
builder for '/nix/store/jhvw6zghykmk08a971ldndqa015k6p35-pantry-0.3.0.0.drv' failed with exit code 1
error: build of '/nix/store/jhvw6zghykmk08a971ldndqa015k6p35-pantry-0.3.0.0.drv' failed
```

I'm out of time for now and don't have any context on these failures so will have to come back to this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81800
