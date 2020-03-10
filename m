From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] brainworkshop: 2020-01-20 -> 2020-03-10
Date: Tue, 10 Mar 2020 07:16:35 +0000
Message-ID: <82220.patch.7f1b74e17b25@nixpkgs.nixlore.dev>
In-Reply-To: <82220@nixpkgs.nixlore.dev>
References: <82220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82220/commits/7f1b74e17b2520d5b9ea086bae808b00010d7220
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/brainworkshop/changes.patch | 13 -------------
 pkgs/games/brainworkshop/default.nix   |  8 +++-----
 2 files changed, 3 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/games/brainworkshop/changes.patch

diff --git a/pkgs/games/brainworkshop/changes.patch b/pkgs/games/brainworkshop/changes.patch
deleted file mode 100644
index 91e032d1baf6..000000000000
--- a/pkgs/games/brainworkshop/changes.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/brainworkshop.pyw b/brainworkshop.pyw
-index b373906..8582188 100644
---- a/brainworkshop.pyw
-+++ b/brainworkshop.pyw
-@@ -4757,7 +4757,7 @@ def scale_brain(dt):
-     brain_graphic.draw()
-     if brain_graphic.width < 56:
-         mode.shrink_brain = False
--        pyglet.clock.unschedule(shrink_brain)
-+        pyglet.clock.unschedule(scale_brain)
-         brain_graphic.scale = 1
-         brain_graphic.position = (field.center_x - brain_graphic.width//2,
-                            field.center_y - brain_graphic.height//2 + 40)
diff --git a/pkgs/games/brainworkshop/default.nix b/pkgs/games/brainworkshop/default.nix
index 515bcdf3efb2..028617b498e5 100644
--- a/pkgs/games/brainworkshop/default.nix
+++ b/pkgs/games/brainworkshop/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "brainworkshop";
-  version = "2020-01-20";
+  version = "2020-03-10";
   name = "${pname}-${version}";
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "samcv";
-    rev = "e33c4c7ee34ce058dc4e099f2cf32db4d56582f3";
-    sha256 = "100j348dkrm1a6cym1wynl0xaas5apavpa3vwxj0d4s8n87a4dvn";
+    rev = "ea817f7e163c4fb07a60b2066c694cba92d23818";
+    sha256 = "1ygbpc3ph0k6iv77b8qcv9qjdnmibi4qaxninrsaxpafa68v1a1h";
   };
 
   buildInputs = [
@@ -19,8 +19,6 @@ stdenv.mkDerivation rec {
     ]))
   ];
 
-  patches = [ ./changes.patch ];
-
   installPhase = ''
     mkdir -p $out/bin
     cp -r ./* $out/bin/
