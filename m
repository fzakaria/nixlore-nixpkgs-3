From: "Dmitry Bushev" <bushevdv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add comments
Date: Sat, 03 Feb 2018 13:55:33 +0000
Message-ID: <34557.patch.817a2dd644be@nixpkgs.nixlore.dev>
In-Reply-To: <34557@nixpkgs.nixlore.dev>
References: <34557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34557/commits/817a2dd644be8415673cf255cfada26210a4b733
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/default.nix          | 1 -
 pkgs/development/haskell-modules/make-package-set.nix | 5 ++++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index c224e3cb8e0c..1658ce793936 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -5,7 +5,6 @@
 , initialPackages ? import ./hackage-packages.nix
 , configurationCommon ? import ./configuration-common.nix
 , configurationNix ? import ./configuration-nix.nix
-, ...
 }:
 
 let
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 3f7fd535ed0d..a1795aa11ec9 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -23,7 +23,10 @@
   # overriding functionality
   extensible-self
 
-, ...
+, # When argument list is extended in master, ellipsis prevent
+  # 'called with unexpected argument' errors and allows us to support
+  # both release and master versions
+  ...
 }:
 
 # return value: a function from self to the package set
