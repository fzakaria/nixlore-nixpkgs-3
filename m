From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] Enable to refer to the unwrapped (real) drv of the wrapped drv
Date: Sun, 12 Apr 2020 20:51:12 +0000
Message-ID: <85103.patch.8999768c461d@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/8999768c461d3940e2817270b8bdea578852571b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix  | 1 +
 pkgs/top-level/all-packages.nix | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index e063e795beb8..6e59ca5e1b9f 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -131,6 +131,7 @@ let
   symlinkJoin {
     name = "runtime-env";
     paths = pkgList;
+    passthru.unwrapped = pkgList;
 
     buildInputs = [ makeWrapper ];
     postBuild = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 679e35ee9962..4ba15d493943 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21194,9 +21194,9 @@ in
 
   pianobooster = qt5.callPackage ../applications/audio/pianobooster { };
 
-  picard = callPackage ../applications/audio/picard { };
+  picard-oldy-wrapped = callPackage ../applications/audio/picard { };
 
-  picard-newly-unwrapped = (picard.override {
+  picard-newly-unwrapped = (picard-oldy-wrapped.override {
     qt5 = qt5 // {
       wrapQtAppsHook = null;
     };
