From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Difficult to override the `Cabal` version used for setup.hs
Date: Thu, 06 Sep 2018 16:27:57 +0000
Message-ID: <46166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46166
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike other dependencies of setup, `Cabal` is not passed as an argument to packages that need it (i.e., all of them). As such, it becomes difficult to override the version Cabal to use. You can override `setupHaskellDepends` for a specific library, but if you want to apply it to all haskell packages you need to do some gymnastics to avoid infinite recursion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46166
