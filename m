From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "haskell generic-builder: Use strictDeps always"
Date: Wed, 04 Jul 2018 11:20:24 +0000
Message-ID: <43016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43016
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#41420.

I am sorry, but that huge lists of overrides in `configuration-common.nix` is completely unmaintainable. This is no tenable solution. We need another way to address these failures, preferably by fixing `cabal2nix` so that it generates proper Nix expressions in the first place.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43016
base-commit: 45f8c2ac29c28060d284318baf0565c13b2b131f
