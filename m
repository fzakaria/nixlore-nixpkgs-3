From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] windowManager.xmonad: Make it configurable and extensible.
Date: Thu, 12 Dec 2013 22:41:15 +0000
Message-ID: <1366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1366
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous windowManager.xmonad option only starts xmonad and
doesn't make ghc available. This assumes that the user has GHC with
access to the xmonad package in his PATH when using xmonad.

My (or specific: @aristidb and my) changes make it possible to use
Xmonad without adding GHC to any profile. This is useful if you want
to add a different GHC to your profile.

This commit introduces some options:
- xmonad.haskellPackages: Controls which Haskell package set & GHC set
  is used to (re)build Xmonad
- xmonad.extraPackages: Function returning a list of additional
  packages to make available to GHC when rebuilding Xmonad
- xmonad.enableContribExtras: Boolean option to build xmonadContrib
  and xmonadExtras.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1366
base-commit: e87515e5198a9b225778caea4c7b88fe27c8fabb
