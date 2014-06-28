From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cabal builder: clean dist and other special files
Date: Sat, 28 Jun 2014 17:36:56 +0000
Message-ID: <3113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3113
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, if we have a dist directory in a Haskell project that nix copies over to
the store, the cabal builder didn't properly rebuilt because all the
file modification dates were changed.

Now we filter the dist directory before we copy it to the store and also
run cabal clean prior to building. The clean is required in the case
were `src` isn't a path but a string, because filterSource refuses to
work in that case.

Fixes NixOS/nixpkgs#3112

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3113
base-commit: bf610b79ff00c0ab09b43dd2fd9a1a3aaa8af9b8
