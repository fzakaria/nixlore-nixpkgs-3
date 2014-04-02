From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Cabal builder: enable SSE2 on i686
Date: Wed, 02 Apr 2014 17:59:14 +0000
Message-ID: <2111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2111
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the hashable package is already SSE2 only, this doesn't harm us.
But it gives us free performance gains and test success for some
numerical libraries.  This only matters on i686, see
http://www.haskell.org/ghc/docs/7.6.3/html/users_guide/bugs.html.

This commit is extra careful to only trigger a full cabal rebuild for
the i686 platform and not for others.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2111
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
