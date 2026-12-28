From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] libretro.scummvm: fix build on darwin
Date: Mon, 28 Dec 2026 02:53:01 +0000
Message-ID: <608313.patch.72efb3c2b82f@nixpkgs.nixlore.dev>
In-Reply-To: <608313@nixpkgs.nixlore.dev>
References: <608313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608313/commits/72efb3c2b82f7ab35e1c804738cb989b85737f54
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/scummvm.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/scummvm.nix b/pkgs/by-name/li/libretroPackages/cores/scummvm.nix
index 94607f73cb4b..9a8681b448db 100644
--- a/pkgs/by-name/li/libretroPackages/cores/scummvm.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/scummvm.nix
@@ -60,6 +60,13 @@ mkLibretroCore {
     # Fix conflicts with glibc index/rindex functions
     sed -i 's/\bindex\b/faad_index/g; s/\brindex\b/faad_rindex/g' deps/libretro-deps/libfaad/libfaad/common.h
 
+    # Conflicts with the C++ <version> header on case-insensitive filesystems
+    rm deps/libretro-deps/libmad/VERSION
+
+    # Old bundled libraries that take macOS for the classic Mac OS
+    sed -i 's/defined(TARGET_OS_MAC)/0/' \
+      deps/libretro-deps/{freetype/src/gzip/{zconf,zutil},libpng/pngpriv,libz/zutil}.h
+
     patchShebangs ./scripts/*
   '';
 
