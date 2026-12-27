From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] libretro.{mame2003,mame2003-plus}: fix build on darwin
Date: Sun, 27 Dec 2026 23:44:45 +0000
Message-ID: <608274.patch.5a78285b1495@nixpkgs.nixlore.dev>
In-Reply-To: <608274@nixpkgs.nixlore.dev>
References: <608274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608274/commits/5a78285b149532af0f206959cc0d0dd23bc0ef4a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix | 3 +++
 pkgs/by-name/li/libretroPackages/cores/mame2003.nix      | 8 ++++++--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
index e6a2de1f8858..a96c40092152 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
@@ -14,6 +14,9 @@ mkLibretroCore {
     hash = "sha256-iJnBX9KKwMfRQvatmjkRbUOH/Ep7i37vLN8nxMk2AVA=";
   };
 
+  # The bundled zlib defines fdopen to NULL on darwin
+  env.NIX_CFLAGS_COMPILE = "-Dfdopen=fdopen";
+
   makefile = "Makefile";
 
   meta = {
diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
index a5d5999f1765..edb04f849d12 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
@@ -14,8 +14,12 @@ mkLibretroCore {
     hash = "sha256-XQZOIhvt8EMO9KUNeOl2mct3FAbOPLp3jBd7TlcjeHY=";
   };
 
-  # Fix build with GCC 14
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Fix build with GCC 14
+    "-Wno-error=incompatible-pointer-types"
+    # The bundled zlib defines fdopen to NULL on darwin
+    "-Dfdopen=fdopen"
+  ];
 
   makefile = "Makefile";
 
