From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix Leksah
Date: Sun, 29 Mar 2015 02:42:18 +0000
Message-ID: <7063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7063
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds Leksah wrapper and adds propagation of gtk3 dependency to gtksourceview (to skip adding it to auto-generated Hackage packages where needed). This also shows fixes needed in `cabal2nix` for some packages to build -- cc @peti . `process-leksah` is removed from dependencies because it is actually needed only for GHC <= 7.2 (maybe we want to make it `null` in later GHCs?).

Not for merging until `cabal2nix` fixes are there!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7063
base-commit: 08bf6c93c52aad248b3e0807ad890c100d90ebf3
