From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bam: use system lua5_4
Date: Sun, 13 Dec 2026 20:59:37 +0000
Message-ID: <602025.patch.e35d04e47ee3@nixpkgs.nixlore.dev>
In-Reply-To: <602025@nixpkgs.nixlore.dev>
References: <602025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602025/commits/e35d04e47ee3e8828310211c8fbf950ac393f6c6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make_unix.sh always compiles the bundled Lua, so the lua5_3 input was
ignored. Build with upstream's Makefile instead, which links the Lua it
finds through pkg-config.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ba/bam/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bam/package.nix b/pkgs/by-name/ba/bam/package.nix
index d704f8e5fa0d..afc384bce2c5 100644
--- a/pkgs/by-name/ba/bam/package.nix
+++ b/pkgs/by-name/ba/bam/package.nix
@@ -2,7 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  lua5_3,
+  lua5_4,
+  pkg-config,
   python3,
 }:
 
@@ -18,11 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    lua5_3
+    pkg-config
     python3
   ];
 
-  buildPhase = "${stdenv.shell} make_unix.sh";
+  buildInputs = [ lua5_4 ];
 
   checkPhase = "${python3.interpreter} scripts/test.py";
 
