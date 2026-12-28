From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] libretro.mupen64plus: fix build on darwin
Date: Mon, 28 Dec 2026 02:52:57 +0000
Message-ID: <608313.patch.3f1bffb8c2f4@nixpkgs.nixlore.dev>
In-Reply-To: <608313@nixpkgs.nixlore.dev>
References: <608313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608313/commits/3f1bffb8c2f4ba1160e0d9dd5d3107f8a16c8f05
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/mupen64plus.nix        | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix b/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
index f6ea06fbda5e..8b014a59e545 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
@@ -41,6 +41,12 @@ mkLibretroCore {
     })
   ];
 
+  # fp.h is a header of the classic Mac OS
+  postPatch = ''
+    substituteInPlace custom/dependencies/libpng/pngpriv.h \
+      --replace-fail "defined(__SC__) || defined(TARGET_OS_MAC)" "defined(__SC__)"
+  '';
+
   extraNativeBuildInputs = [
     nasm
   ];
@@ -56,9 +62,15 @@ mkLibretroCore {
     "HAVE_PARALLEL_RSP=1"
     "HAVE_THR_AL=1"
     "LLE=1"
+  ]
+  # The dynarec doesn't support darwin
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     "WITH_DYNAREC=${stdenv.hostPlatform.parsed.cpu.name}"
   ];
 
+  # The bundled zlib defines fdopen to NULL on darwin
+  env.NIX_CFLAGS_COMPILE = "-Dfdopen=fdopen";
+
   meta = {
     description = "Libretro port of Mupen64 Plus";
     homepage = "https://github.com/libretro/mupen64plus-libretro-nx";
