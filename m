From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/49] boost182: drop
Date: Mon, 14 Dec 2026 21:11:11 +0000
Message-ID: <602490.patch.a43347f4071b@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/a43347f4071b97446bf36035b55b61f5e6541871
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211111.b3eN2ZdVLtNIfzCTG9W-po4lzr2R3f9Na37r2S_CZKg@z>

---
 pkgs/development/libraries/boost/1.82.nix    | 19 -------------------
 pkgs/development/libraries/boost/default.nix |  1 -
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  1 -
 4 files changed, 1 insertion(+), 21 deletions(-)
 delete mode 100644 pkgs/development/libraries/boost/1.82.nix

diff --git a/pkgs/development/libraries/boost/1.82.nix b/pkgs/development/libraries/boost/1.82.nix
deleted file mode 100644
index 6da7d3729b48..000000000000
--- a/pkgs/development/libraries/boost/1.82.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ callPackage, fetchurl, ... }@args:
-
-callPackage ./generic.nix (
-  args
-  // rec {
-    version = "1.82.0";
-
-    src = fetchurl {
-      urls = [
-        "mirror://sourceforge/boost/boost_${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.bz2"
-        "https://boostorg.jfrog.io/artifactory/main/release/${version}/source/boost_${
-          builtins.replaceStrings [ "." ] [ "_" ] version
-        }.tar.bz2"
-      ];
-      # SHA256 from http://www.boost.org/users/history/version_1_82_0.html
-      sha256 = "a6e1ab9b0860e6a2881dd7b21fe9f737a095e5f33a3a874afc6a345228597ee6";
-    };
-  }
-)
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
index 5c1d58a22d01..fb002d3ee48f 100644
--- a/pkgs/development/libraries/boost/default.nix
+++ b/pkgs/development/libraries/boost/default.nix
@@ -23,7 +23,6 @@ in
   boost178 = makeBoost ./1.78.nix;
   boost179 = makeBoost ./1.79.nix;
   boost181 = makeBoost ./1.81.nix;
-  boost182 = makeBoost ./1.82.nix;
   boost183 = makeBoost ./1.83.nix;
   boost186 = makeBoost ./1.86.nix;
   boost187 = makeBoost ./1.87.nix;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 112b2591555e..8f22a07e1e46 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -465,6 +465,7 @@ mapAliases {
   boolector = throw "'boolector' has been removed because it is archived upstream. Consider 'bitwuzla' as an alternative."; # Added 2026-11-04
   boost177 = throw "Boost 1.77 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-04-20
   boost180 = throw "Boost 1.80 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-12-12
+  boost182 = throw "Boost 1.82 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-12-12
   bosun = throw "bosun has been removed as upstream stopped maintenance"; # Added 2026-07-16
   botamusique = throw "botamusique has been removed as upstream stopped maintenance"; # Added 2026-06-28
   botan2 = throw "botan2 has been removed as it is EOL"; # Added 2025-10-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3504c3fa82ef..3d2886d9e7e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4936,7 +4936,6 @@ with pkgs;
     boost178
     boost179
     boost181
-    boost182
     boost183
     boost186
     boost187
