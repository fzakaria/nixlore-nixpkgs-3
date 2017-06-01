From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] Backport haskell updates from master
Date: Thu, 01 Jun 2017 15:10:35 +0000
Message-ID: <26300.patch.e7a82346b203@nixpkgs.nixlore.dev>
In-Reply-To: <26300@nixpkgs.nixlore.dev>
References: <26300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26300/commits/e7a82346b203bd6a72c7a540e787f142ee80a0bf
X-GitHub-Login: cynic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/7.10.3.nix     |    1 -
 pkgs/development/compilers/ghc/head.nix       |   12 +-
 pkgs/development/compilers/ghcjs/base.nix     |    3 +-
 pkgs/development/compilers/ghcjs/head.nix     |    2 -
 pkgs/development/compilers/ghcjs/shims.nix    |    4 +-
 .../haskell-modules/configuration-common.nix  |   83 +-
 .../configuration-ghc-6.12.x.nix              |    2 +-
 .../configuration-ghc-7.0.x.nix               |    1 +
 .../configuration-ghc-7.10.x.nix              |   14 +-
 .../configuration-ghc-7.2.x.nix               |    3 +-
 .../configuration-ghc-7.4.x.nix               |    9 +-
 .../configuration-ghc-7.6.x.nix               |   11 +-
 .../configuration-ghc-7.8.x.nix               |    9 +
 .../configuration-ghc-8.0.x.nix               |   13 -
 .../configuration-ghc-head.nix                |    3 +-
 .../haskell-modules/configuration-ghcjs.nix   |   17 +-
 .../configuration-hackage2nix.yaml            |  742 ++-
 .../configuration-halvm-2.4.0.nix             |   59 +
 .../haskell-modules/configuration-nix.nix     |   24 +-
 pkgs/development/haskell-modules/default.nix  |  101 +-
 .../haskell-modules/generic-builder.nix       |   36 +-
 .../haskell-modules/generic-stack-builder.nix |    1 -
 .../haskell-modules/hackage-packages.nix      | 5021 +++--------------
 pkgs/development/haskell-modules/lib.nix      |    7 +
 .../haskell-modules/make-package-set.nix      |  133 +
 .../haskell-modules/with-packages-wrapper.nix |    9 +-
 .../tools/haskell/leksah/default.nix          |    2 -
 pkgs/top-level/haskell-packages.nix           |   15 +-
 28 files changed, 1835 insertions(+), 4502 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/configuration-halvm-2.4.0.nix
 create mode 100644 pkgs/development/haskell-modules/make-package-set.nix

[nixlore: this patch is 530999 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/ghc/7.10.3.nix b/pkgs/development/compilers/ghc/7.10.3.nix
diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
diff --git a/pkgs/development/compilers/ghcjs/base.nix b/pkgs/development/compilers/ghcjs/base.nix
diff --git a/pkgs/development/compilers/ghcjs/head.nix b/pkgs/development/compilers/ghcjs/head.nix
diff --git a/pkgs/development/compilers/ghcjs/shims.nix b/pkgs/development/compilers/ghcjs/shims.nix
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-6.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-6.12.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.0.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.2.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.4.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-head.nix b/pkgs/development/haskell-modules/configuration-ghc-head.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
diff --git a/pkgs/development/haskell-modules/configuration-halvm-2.4.0.nix b/pkgs/development/haskell-modules/configuration-halvm-2.4.0.nix
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
diff --git a/pkgs/development/haskell-modules/generic-stack-builder.nix b/pkgs/development/haskell-modules/generic-stack-builder.nix
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
diff --git a/pkgs/development/tools/haskell/leksah/default.nix b/pkgs/development/tools/haskell/leksah/default.nix
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e7a82346b203bd6a72c7a540e787f142ee80a0bf.patch
