From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/50] gnuradio3_7-with-packages: fix ofborg eval error
Date: Sun, 05 Apr 2020 21:49:38 +0000
Message-ID: <84401.patch.0614d093ad1a@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/0614d093ad1a117667d02f4e693adbf3509723b0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 9 ++++++++-
 pkgs/top-level/all-packages.nix              | 1 +
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index a5209bdcc614..6bee817ec713 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -2,6 +2,7 @@
 , CoreAudio
 , python2
 , python3
+, lib
 }:
 
 rec {
@@ -31,7 +32,13 @@ rec {
     plugins = plugins3_7;
     unwrapped = unwrapped3_7;
     python = python2;
-    extraPackages = plugins3_7;
+    extraPaths = lib.attrValues plugins3_7;
+  };
+  gnuradio3_7-full = callPackage ./wrapper.nix {
+    plugins = plugins3_7;
+    unwrapped = unwrapped3_7-full;
+    python = python2;
+    extraPaths = lib.attrValues plugins3_7;
   };
   plugins3_7 = rec {
     ais = callPackage ./plugins/ais.nix { gnuradio = unwrapped3_7; gr-osmosdr = osmosdr;};
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e738ae48d41c..1fac0e094c97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19299,6 +19299,7 @@ in
     # wrapped versions
     gnuradio3_7
     gnuradio3_7-full
+    gnuradio3_7-with-packages # with all available plugins wrapped as well
     # Please use this one as a library
     gnuradio3_7-no-gui
   ;
