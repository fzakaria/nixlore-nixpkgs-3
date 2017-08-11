From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] haskell: copy current state from master branch (LTS 8.20)
Date: Fri, 11 Aug 2017 13:32:22 +0000
Message-ID: <28153.patch.180bbd462b48@nixpkgs.nixlore.dev>
In-Reply-To: <28153@nixpkgs.nixlore.dev>
References: <28153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28153/commits/180bbd462b48045b0f62e1ace0baedab00e3f2b9
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/head.nix       |   21 +-
 .../haskell-modules/configuration-common.nix  |    7 +-
 .../configuration-ghc-7.0.x.nix               |    4 +
 .../configuration-ghc-7.2.x.nix               |   11 +-
 .../configuration-ghc-7.4.x.nix               |    7 +-
 .../configuration-ghc-7.6.x.nix               |    3 +-
 .../configuration-ghc-7.8.x.nix               |    3 +-
 .../configuration-ghc-8.0.x.nix               |    2 +
 .../configuration-ghc-8.2.x.nix               |    2 +
 .../configuration-hackage2nix.yaml            |  201 +-
 .../haskell-modules/configuration-nix.nix     |   16 +-
 .../haskell-modules/hackage-packages.nix      | 3644 +++++++++++------
 .../haskell-modules/make-package-set.nix      |    2 +-
 13 files changed, 2604 insertions(+), 1319 deletions(-)

[nixlore: this patch is 326307 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.0.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.2.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.4.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/180bbd462b48045b0f62e1ace0baedab00e3f2b9.patch
