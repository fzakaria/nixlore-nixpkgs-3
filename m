From: "Philip Horger" <campadrenalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hawkthorne: Depend on 'love', pass specific version via all-packages.nix
Date: Sun, 31 Aug 2014 06:53:38 +0000
Message-ID: <3887.patch.a4a1c6add857@nixpkgs.nixlore.dev>
In-Reply-To: <3887@nixpkgs.nixlore.dev>
References: <3887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3887/commits/a4a1c6add8574a7ec55fd2d4ab0e2b639cc195d2
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hawkthorne/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/hawkthorne/default.nix b/pkgs/games/hawkthorne/default.nix
index b613f9dd3fe4..4a99ec447640 100644
--- a/pkgs/games/hawkthorne/default.nix
+++ b/pkgs/games/hawkthorne/default.nix
@@ -1,4 +1,4 @@
-{ fetchgit, stdenv, love_0_9, curl, zip }:
+{ fetchgit, stdenv, love, curl, zip }:
 
 stdenv.mkDerivation rec {
   version = "0.9.1";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    love_0_9 curl zip
+    love curl zip
   ];
 
   patches = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ceea939017f6..4469e3c02e97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1280,7 +1280,7 @@ let
 
   haveged = callPackage ../tools/security/haveged { };
 
-  hawkthorne = callPackage ../games/hawkthorne { };
+  hawkthorne = callPackage ../games/hawkthorne { love = love_0_9; };
 
   hardlink = callPackage ../tools/system/hardlink { };
 
