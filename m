From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/73] feat: add caribou
Date: Tue, 26 Nov 2019 03:11:24 +0000
Message-ID: <74242.patch.e31bcd6bdd6f@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/e31bcd6bdd6f797ac5c10e41eda411416a7292f9
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cjs/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
index 1a4364f6273c..78be9b1f5b53 100644
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ b/pkgs/desktops/cinnamon/cjs/default.nix
@@ -8,7 +8,8 @@
   stdenv,
   wrapGAppsHook,
   python3,
-  cairo }:
+  cairo,
+  gnome3 }:
 
 stdenv.mkDerivation rec {
   pname = "cjs";
@@ -27,9 +28,10 @@ stdenv.mkDerivation rec {
     pkgconfig
     spidermonkey_52
 
-    # test: try to fix cairo bug
-    (python3.withPackages (pp: with pp; [ setproctitle pygobject3 pycairo ]))
+    # fix cairo bug
+    # (python3.withPackages (pp: with pp; [ setproctitle pygobject3 pycairo ]))
     cairo
+    caribou
   ];
 
   nativeBuildInputs = [
