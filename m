From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] cacert: Allow this to be referenced before the real fetchurl is available
Date: Sun, 31 May 2015 02:39:00 +0000
Message-ID: <8082.patch.517c161ed19f@nixpkgs.nixlore.dev>
In-Reply-To: <8082@nixpkgs.nixlore.dev>
References: <8082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8082/commits/517c161ed19fe803c510cd7d5441a148968bb6f2
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/cacert/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix   | 8 +++++++-
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
index 205d051ddb29..d743fc47b946 100644
--- a/pkgs/data/misc/cacert/default.nix
+++ b/pkgs/data/misc/cacert/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, nss, curl-full, perl, perlPackages }:
+{ stdenv, nss, curl, perl, perlPackages }:
 
 stdenv.mkDerivation rec {
   name = "nss-cacert-${nss.version}";
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
   src = nss.src;
 
   postPatch = ''
-    unpackFile ${curl-full.src};
+    unpackFile ${curl.src};
   '';
 
   nativeBuildInputs = [ perl ] ++ (with perlPackages; [ LWP ]);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78be647f15ae..65530408d581 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10165,7 +10165,13 @@ let
 
   bakoma_ttf = callPackage ../data/fonts/bakoma-ttf { };
 
-  cacert = callPackage ../data/misc/cacert { };
+  cacert = callPackage ../data/misc/cacert {
+    nss = nss.override { fetchurl = fetchurlBoot; };
+    perlPackages = recurseIntoAttrs (import ./perl-packages.nix {
+      pkgs = pkgs // { fetchurl = fetchurlBoot; };
+      overrides = (config.perlPackageOverrides or (p: {})) pkgs;
+    });
+  };
 
   caladea = callPackage ../data/fonts/caladea {};
 
