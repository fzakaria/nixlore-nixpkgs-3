From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/49] boost189: drop
Date: Mon, 14 Dec 2026 21:11:12 +0000
Message-ID: <602490.patch.1eae30bb9703@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/1eae30bb97034d810a278bd17b8991baa65036fb
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211112.Tori5bSkPG9LadfjM69Z1guQYMA81coX7on4F2A-TyQ@z>

---
 pkgs/development/libraries/boost/1.89.nix    | 19 -------------------
 pkgs/development/libraries/boost/default.nix |  1 -
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  1 -
 4 files changed, 1 insertion(+), 21 deletions(-)
 delete mode 100644 pkgs/development/libraries/boost/1.89.nix

diff --git a/pkgs/development/libraries/boost/1.89.nix b/pkgs/development/libraries/boost/1.89.nix
deleted file mode 100644
index 4a6611faa3af..000000000000
--- a/pkgs/development/libraries/boost/1.89.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ callPackage, fetchurl, ... }@args:
-
-callPackage ./generic.nix (
-  args
-  // rec {
-    version = "1.89.0";
-
-    src = fetchurl {
-      urls = [
-        "mirror://sourceforge/boost/boost_${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.bz2"
-        "https://boostorg.jfrog.io/artifactory/main/release/${version}/source/boost_${
-          builtins.replaceStrings [ "." ] [ "_" ] version
-        }.tar.bz2"
-      ];
-      # SHA256 from http://www.boost.org/users/history/version_1_89_0.html
-      sha256 = "85a33fa22621b4f314f8e85e1a5e2a9363d22e4f4992925d4bb3bc631b5a0c7a";
-    };
-  }
-)
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
index fb002d3ee48f..84d4484a7012 100644
--- a/pkgs/development/libraries/boost/default.nix
+++ b/pkgs/development/libraries/boost/default.nix
@@ -27,7 +27,6 @@ in
   boost186 = makeBoost ./1.86.nix;
   boost187 = makeBoost ./1.87.nix;
   boost188 = makeBoost ./1.88.nix;
-  boost189 = makeBoost ./1.89.nix;
   boost190 = makeBoost ./1.90.nix;
   boost191 = makeBoost ./1.91.nix;
   boost192 = makeBoost ./1.92.nix;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8f22a07e1e46..6e9624869e45 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -466,6 +466,7 @@ mapAliases {
   boost177 = throw "Boost 1.77 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-04-20
   boost180 = throw "Boost 1.80 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-12-12
   boost182 = throw "Boost 1.82 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-12-12
+  boost189 = throw "Boost 1.89 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-12-12
   bosun = throw "bosun has been removed as upstream stopped maintenance"; # Added 2026-07-16
   botamusique = throw "botamusique has been removed as upstream stopped maintenance"; # Added 2026-06-28
   botan2 = throw "botan2 has been removed as it is EOL"; # Added 2025-10-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d2886d9e7e7..9dcec4fe4d12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4940,7 +4940,6 @@ with pkgs;
     boost186
     boost187
     boost188
-    boost189
     boost190
     boost191
     boost192
