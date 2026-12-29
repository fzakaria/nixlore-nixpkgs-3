From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.bdanmaku: 0-unstable-2025-01-15 -> 0-unstable-2026-12-29
Date: Tue, 29 Dec 2026 22:22:43 +0000
Message-ID: <609173.patch.cf1ab0b18441@nixpkgs.nixlore.dev>
In-Reply-To: <609173@nixpkgs.nixlore.dev>
References: <609173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609173/commits/cf1ab0b18441043c01b300bd83f44bfc0bbd3030
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/mp/mpv/scripts/bdanmaku.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix b/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
index 05d8924e5e74..511be28c24a9 100644
--- a/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
+++ b/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
@@ -2,20 +2,21 @@
   lib,
   buildLua,
   fetchFromGitHub,
-  nix-update-script,
+  nix-update,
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
+  passthru.updateScript = writeShellScript "update-bdanmaku" ''
+    exec ${lib.getExe nix-update} --version=branch=master mpvScripts.bdanmaku
+  '';
 
   meta = {
     description = "Mpv plugin to correctly display Bilibili danmaku, powered by biliass";
