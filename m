From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] Say hello to our brand-new Haskell infrastructure.
Date: Mon, 02 Mar 2015 08:17:50 +0000
Message-ID: <6626.patch.e500e7c5c852@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/e500e7c5c85200f8fdefdf2be3965141ba870093
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54baa53df1e2e43f686a54b2ac1b8408d0b26742)

Trivial conflict

Conflicts:
	pkgs/top-level/all-packages.nix
---
 .../haskell-modules/compat-layer.nix          |   3846 +
 .../haskell-modules/configuration-common.nix  |    375 +
 .../configuration-ghc-7.6.x.nix               |     39 +
 .../configuration-ghc-7.8.x.nix               |     51 +
 .../configuration-ghc-7.9.x.nix               |     41 +
 .../haskell-modules/configuration-ghcjs.nix   |     49 +
 pkgs/development/haskell-modules/default.nix  |     51 +
 .../haskell-modules/generic-builder.nix       |    203 +
 .../haskell-modules/ghc-paths-nix.patch       |     43 +
 .../haskell-modules/hackage-packages.nix      | 119730 +++++++++++++++
 pkgs/development/haskell-modules/lib.nix      |      7 +
 .../haskell-modules/with-packages-wrapper.nix |     79 +
 pkgs/top-level/all-packages.nix               |      9 +-
 pkgs/top-level/haskell-ng.nix                 |     51 +
 14 files changed, 124572 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/compat-layer.nix
 create mode 100644 pkgs/development/haskell-modules/configuration-common.nix
 create mode 100644 pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix
 create mode 100644 pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
 create mode 100644 pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix
 create mode 100644 pkgs/development/haskell-modules/configuration-ghcjs.nix
 create mode 100644 pkgs/development/haskell-modules/default.nix
 create mode 100644 pkgs/development/haskell-modules/generic-builder.nix
 create mode 100644 pkgs/development/haskell-modules/ghc-paths-nix.patch
 create mode 100644 pkgs/development/haskell-modules/hackage-packages.nix
 create mode 100644 pkgs/development/haskell-modules/lib.nix
 create mode 100644 pkgs/development/haskell-modules/with-packages-wrapper.nix
 create mode 100644 pkgs/top-level/haskell-ng.nix

[nixlore: this patch is 4865503 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/compat-layer.nix b/pkgs/development/haskell-modules/compat-layer.nix
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
diff --git a/pkgs/development/haskell-modules/ghc-paths-nix.patch b/pkgs/development/haskell-modules/ghc-paths-nix.patch
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/haskell-ng.nix b/pkgs/top-level/haskell-ng.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e500e7c5c85200f8fdefdf2be3965141ba870093.patch
