From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libretro.bluemsx: fix build on darwin
Date: Sun, 27 Dec 2026 23:44:40 +0000
Message-ID: <608274.patch.6bc92c113bff@nixpkgs.nixlore.dev>
In-Reply-To: <608274@nixpkgs.nixlore.dev>
References: <608274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608274/commits/6bc92c113bffb3ccdd4056f0220e30d664a16da8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/bluemsx.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/bluemsx.nix b/pkgs/by-name/li/libretroPackages/cores/bluemsx.nix
index 0bcb1d1e399c..52860800638b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/bluemsx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/bluemsx.nix
@@ -14,6 +14,20 @@ mkLibretroCore {
     hash = "sha256-i2BMqa4jl4KZLBiaKJKVu1QAh9AgAWvp1t9h+k4+dmA=";
   };
 
+  # get_crc_table() returns a table of z_crc_t, not of unsigned long
+  postPatch = ''
+    substituteInPlace Src/Unzip/{crypt.h,unzip.c,zip.c} \
+      --replace-fail "const unsigned long* pcrc_32_tab" "const z_crc_t* pcrc_32_tab"
+    substituteInPlace Src/Unzip/crypt.h \
+      --replace-fail "const unsigned long *pcrc_32_tab" "const z_crc_t *pcrc_32_tab"
+  '';
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    # The bundled zlib defines fdopen to NULL on darwin
+    "-Dfdopen=fdopen"
+    "-Wno-error=incompatible-pointer-types"
+  ];
+
   meta = {
     description = "Port of BlueMSX to libretro";
     homepage = "https://github.com/libretro/blueMSX-libretro";
