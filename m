From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.WakaTime.vscode-wakatime: prefer local wakatime
Date: Thu, 12 Mar 2020 15:51:22 +0000
Message-ID: <82417.patch.aeecaa285bd5@nixpkgs.nixlore.dev>
In-Reply-To: <82417@nixpkgs.nixlore.dev>
References: <82417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82417/commits/aeecaa285bd576dfd0964fb7c23dc94f5d6fc53f
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/wakatime/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/wakatime/default.nix b/pkgs/misc/vscode-extensions/wakatime/default.nix
index 30b2f94f1a58..5bfb1da4735b 100644
--- a/pkgs/misc/vscode-extensions/wakatime/default.nix
+++ b/pkgs/misc/vscode-extensions/wakatime/default.nix
@@ -1,4 +1,4 @@
-{ stdenv
+{ lib
 , wakatime, vscode-utils }:
 
 let
@@ -12,12 +12,18 @@ in
       sha256 = "0bwxz8dg00k8frnvkvcngll5yaf9k7z13dg309vmw8xbdgkiyid4";
     };
 
+    postUnpack = ''
+      mkdir -p $sourceRoot/wakatime-master
+      cp -rt $sourceRoot/wakatime-master --no-preserve=all ${wakatime}/lib/python*/site-packages/wakatime
+    '';
+
+    # Should check on every version bump
+    # https://github.com/wakatime/vscode-wakatime/blob/8c5065e6c6309fb0dc0dc94d4829d738058002ea/src/dependencies.ts#L30
     postPatch = ''
-      mkdir -p wakatime-master
-      cp -rt wakatime-master --no-preserve=all ${wakatime}/lib/python*/site-packages/wakatime
+      sed -i "s@\(this.standalone\)\(?this.checkAndInstallStandaloneCli(e)\)@(!this.isCliInstalled()\&\&\1)\2@" dist/extension.js
     '';
 
-    meta = with stdenv.lib; {
+    meta = with lib; {
       description = ''
         Visual Studio Code plugin for automatic time tracking and metrics generated
         from your programming activity
