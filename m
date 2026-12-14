From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/49] boost180: drop
Date: Mon, 14 Dec 2026 21:11:10 +0000
Message-ID: <602490.patch.52041bf801ce@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/52041bf801cedaed78734c43f6fade21e35ed2bd
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211110.4wQn7SwjFzH0Cw9EcEU4n7EIW47jEGrAHEeuw4g-Z_Q@z>

Nothing uses it in tree anymore.
---
 pkgs/development/libraries/boost/1.80.nix    | 19 -------------------
 pkgs/development/libraries/boost/default.nix |  1 -
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  1 -
 4 files changed, 1 insertion(+), 21 deletions(-)
 delete mode 100644 pkgs/development/libraries/boost/1.80.nix

diff --git a/pkgs/development/libraries/boost/1.80.nix b/pkgs/development/libraries/boost/1.80.nix
deleted file mode 100644
index 46376b14d572..000000000000
--- a/pkgs/development/libraries/boost/1.80.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ callPackage, fetchurl, ... }@args:
-
-callPackage ./generic.nix (
-  args
-  // rec {
-    version = "1.80.0";
-
-    src = fetchurl {
-      urls = [
-        "mirror://sourceforge/boost/boost_${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.bz2"
-        "https://boostorg.jfrog.io/artifactory/main/release/${version}/source/boost_${
-          builtins.replaceStrings [ "." ] [ "_" ] version
-        }.tar.bz2"
-      ];
-      # SHA256 from http://www.boost.org/users/history/version_1_80_0.html
-      sha256 = "1e19565d82e43bc59209a168f5ac899d3ba471d55c7610c677d4ccf2c9c500c0";
-    };
-  }
-)
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
index af385818b722..5c1d58a22d01 100644
--- a/pkgs/development/libraries/boost/default.nix
+++ b/pkgs/development/libraries/boost/default.nix
@@ -22,7 +22,6 @@ in
 {
   boost178 = makeBoost ./1.78.nix;
   boost179 = makeBoost ./1.79.nix;
-  boost180 = makeBoost ./1.80.nix;
   boost181 = makeBoost ./1.81.nix;
   boost182 = makeBoost ./1.82.nix;
   boost183 = makeBoost ./1.83.nix;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0bf5f0d06879..112b2591555e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -464,6 +464,7 @@ mapAliases {
   bombono = throw "'bombono' has been removed as it is abandoned upstream and depends on deprecated gtk2"; # Added 2026-07-31
   boolector = throw "'boolector' has been removed because it is archived upstream. Consider 'bitwuzla' as an alternative."; # Added 2026-11-04
   boost177 = throw "Boost 1.77 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-04-20
+  boost180 = throw "Boost 1.80 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-12-12
   bosun = throw "bosun has been removed as upstream stopped maintenance"; # Added 2026-07-16
   botamusique = throw "botamusique has been removed as upstream stopped maintenance"; # Added 2026-06-28
   botan2 = throw "botan2 has been removed as it is EOL"; # Added 2025-10-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a700efc3be2a..3504c3fa82ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4935,7 +4935,6 @@ with pkgs;
   inherit (callPackage ../development/libraries/boost { inherit (buildPackages) boost-build; })
     boost178
     boost179
-    boost180
     boost181
     boost182
     boost183
