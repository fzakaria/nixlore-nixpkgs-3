From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libretro.np2kai: fix undefined symbols
Date: Sun, 27 Dec 2026 21:15:51 +0000
Message-ID: <608225.patch.ea7be3e02f46@nixpkgs.nixlore.dev>
In-Reply-To: <608225@nixpkgs.nixlore.dev>
References: <608225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608225/commits/ea7be3e02f46adb446a19c8a922cabf40bfc53ef
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/np2kai.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/np2kai.nix b/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
index e4b2e9c8f97d..a6d9c83c612d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
@@ -27,6 +27,12 @@ mkLibretroCore rec {
     "-Wno-error=int-conversion"
   ];
 
+  postPatch = ''
+    # Missing from the list of sources, which leaves the core with undefined symbols
+    substituteInPlace sdl/Makefile.common \
+      --replace-fail '$(NP2_PATH)/sound/adpcmc.c' '$(NP2_PATH)/sound/adpcmc.c $(NP2_PATH)/sound/ymzadpcmc.c $(NP2_PATH)/sound/ymzadpcmg.c'
+  '';
+
   preBuild = "cd sdl";
 
   meta = {
