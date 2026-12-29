From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.bdanmaku: 0-unstable-2025-01-15 -> 0-unstable-2026-12-29
Date: Tue, 29 Dec 2026 22:22:43 +0000
Message-ID: <609173.patch.25ddf4283a90@nixpkgs.nixlore.dev>
In-Reply-To: <609173@nixpkgs.nixlore.dev>
References: <609173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609173/commits/25ddf4283a90bc12cea6ab66208be84150c4090c
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/mp/mpv/scripts/bdanmaku.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix b/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
index 05d8924e5e74..ccb84ce3dea2 100644
--- a/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
+++ b/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
@@ -3,19 +3,20 @@
   buildLua,
   fetchFromGitHub,
   nix-update-script,
+  writeShellScript,
   biliass,
 }:
 
 buildLua {
   pname = "bdanmaku";
-  version = "0-unstable-2025-01-15";
+  version = "0-unstable-2026-12-29";
 
   scriptPath = "bdanmaku.lua";
   src = fetchFromGitHub {
     owner = "UlyssesZh";
     repo = "bdanmaku";
-    rev = "c9f2dca413a7148a662f006b8c524ccbd7a1945b";
-    hash = "sha256-XbkKXZoC+Rqn0gSyyw8sn2VJO73MlatOS0lm2tcwcfY=";
+    rev = "4a70e5e65840932d5e58a6bba9c9b754f82af538";
+    hash = "sha256-SFwPTwfcr0+a16l0E4QyWEZz7/h0vJg2I0J+8xF4oWk=";
   };
 
   passthru.extraWrapperArgs = [
@@ -25,7 +26,9 @@ buildLua {
     (lib.makeBinPath [ biliass ])
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=master" ];
+  };
 
   meta = {
     description = "Mpv plugin to correctly display Bilibili danmaku, powered by biliass";
