From: "Mark Polyakov" <mark@markasoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] update to zingo 3.1.1-210
Date: Sun, 12 Jul 2026 22:56:02 +0000
Message-ID: <541239.patch.74112d48789a@nixpkgs.nixlore.dev>
In-Reply-To: <541239@nixpkgs.nixlore.dev>
References: <541239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541239/commits/74112d48789a5ef5b85c54e87ca342b6f75c2201
X-GitHub-Login: markasoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zingo-pc/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/zi/zingo-pc/package.nix b/pkgs/by-name/zi/zingo-pc/package.nix
index a99822bf6789..958a634c6fa0 100644
--- a/pkgs/by-name/zi/zingo-pc/package.nix
+++ b/pkgs/by-name/zi/zingo-pc/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   nodejs,
   pkg-config,
-  electron_40,
+  electron_45,
   gitMinimal,
   asar,
   aws-lc,
@@ -38,7 +38,7 @@
 
 # When bumping the version, the tag is derived automatically as `zingo-pc-${version}`.
 let
-  version = "2.0.28-204";
+  version = "3.1.1-210";
   tag = "zingo-pc-${version}";
   saplingSpendParams = fetchurl {
     url = "https://download.z.cash/downloads/sapling-spend.params";
@@ -59,14 +59,14 @@ let
     owner = "zingolabs";
     repo = "zingo-pc";
     inherit tag;
-    hash = "sha256-VG0PoY/ASXwr2+Lh6VjneWwWgzKGJM9fM8/nEbuf/yM=";
+    hash = "sha256-jWNuKuOcd/mhxCSWrEfUBgzDpmaYm975V6vrwH2ZUpQ=";
   };
   zingo-native = rustPlatform.buildRustPackage {
     pname = "zingolib-native";
     inherit version;
 
     src = src + "/native";
-    cargoHash = "sha256-DfoMKmsUoU87fZLKcBnnVQUZ2Ii5T5MhSgq+5s36gnw=";
+    cargoHash = "sha256-THWEKAuKiItmp2LP+X/hPxIuZxk0tKARs4qpi48idlE=";
 
     env.HOME = zcashParamsHome;
     env.XDG_DATA_HOME = zcashParamsHome;
@@ -83,6 +83,16 @@ let
       gitMinimal
     ];
 
+    cargoTestFlags = [
+      # this skips examples, at time of writing the examples had bitrot because the official CI doesn't exercise them either.
+      # see https://github.com/zingolabs/zingo-pc/issues/527
+      "--tests"
+    ];
+    checkFlags = [
+      # this one looks for a special file in the /build directory
+      "--skip=lock_discipline_tests::a_wallet_the_background_holds_is_refused_on_screen_until_it_is_closed"
+    ];
+
     installPhase = ''
       runHook preInstall
 
@@ -92,7 +102,7 @@ let
       runHook postInstall
     '';
   };
-  electron = electron_40;
+  electron = electron_45;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zingo-pc";
@@ -103,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-Ew+agf73tN5Wept5qU07etknP1FKv9wJjmKUUkgTbfY=";
+    hash = "sha256-+RxynaGzHjGGBt81IVHz2/LUs3WkwEG+AQx6Yhcpof4=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
