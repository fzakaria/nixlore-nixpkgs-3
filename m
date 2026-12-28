From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.pcsx2: enable on aarch64-linux and darwin
Date: Mon, 28 Dec 2026 10:53:57 +0000
Message-ID: <608413.patch.bcb4a0cc09fe@nixpkgs.nixlore.dev>
In-Reply-To: <608413@nixpkgs.nixlore.dev>
References: <608413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608413/commits/bcb4a0cc09fe79d25fcaefd7a850d3eaecb2cb23
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/pcsx2.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
index ec31a12038c9..a8d636c59fd3 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   mkLibretroCore,
 }:
@@ -18,14 +19,18 @@ mkLibretroCore (finalAttrs: {
 
   makeFlags = [
     "GIT_VERSION=${builtins.substring 0 7 finalAttrs.src.rev}"
-    # Upstream uses `uname -p`, which prints "unknown" in our builds
-    "IS_X86=1"
-  ];
+  ]
+  # Upstream uses `uname -p`, which prints "unknown" in our builds
+  ++ lib.optional stdenv.hostPlatform.isx86_64 "IS_X86=1";
 
   meta = {
     description = "Port of PCSX2 to libretro (ParaLLEl PS2)";
     homepage = "https://github.com/libretro/parallel-ps2";
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.x86;
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
   };
 })
