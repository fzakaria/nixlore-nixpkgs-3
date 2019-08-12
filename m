From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/30] seadrive-gui: add maintainer
Date: Mon, 12 Aug 2019 20:14:33 +0000
Message-ID: <66540.patch.8b1e9adb7423@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/8b1e9adb742385a12caa5c6578ec7379290d1a46
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seadrive-daemon: add maintainer
---
 maintainers/maintainer-list.nix                          | 5 +++++
 pkgs/applications/networking/seadrive-daemon/default.nix | 5 +++--
 pkgs/applications/networking/seadrive-gui/default.nix    | 9 +++++----
 3 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23168ff16e9e..0de10fc3ca75 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2631,6 +2631,11 @@
     github = "juliendehos";
     name = "Julien Dehos";
   };
+  justinlovinger = {
+    email = "git@justinlovinger.com";
+    github = "JustinLovinger";
+    name = "Justin Lovinger";
+  };
   justinwoo = {
     email = "moomoowoo@gmail.com";
     github = "justinwoo";
diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index 948df5951573..fef239478d14 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -44,10 +44,11 @@ in stdenv.mkDerivation rec {
     mv * $out/
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = "https://www.seafile.com/en/home/";
     description = "Enables you to access files on the Seafile server without syncing to local disk. It works like a network drive";
     platforms = [ "x86_64-linux" ];
-    license = stdenv.lib.licenses.unfree;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ justinlovinger ];
   };
 }
diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
index 78ae10eb8f7c..b9178d0f2161 100644
--- a/pkgs/applications/networking/seadrive-gui/default.nix
+++ b/pkgs/applications/networking/seadrive-gui/default.nix
@@ -50,10 +50,11 @@ stdenv.mkDerivation rec {
     makeWrapper ${seadrive-daemon}/bin/seadrive $out/bin/seadrive
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = https://github.com/haiwen/seadrive-gui;
     description = "GUI part of Seafile drive";
-    license = stdenv.lib.licenses.asl20;
-    platforms = stdenv.lib.platforms.all;
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ justinlovinger ];
   };
-}
\ No newline at end of file
+}
