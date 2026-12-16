From: "Nawamin M." <naminx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guacamole-server: fix FreeRDP 3 plugin loading
Date: Wed, 16 Dec 2026 04:00:37 +0000
Message-ID: <603047.patch.2f42c61bcd2b@nixpkgs.nixlore.dev>
In-Reply-To: <603047@nixpkgs.nixlore.dev>
References: <603047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603047/commits/2f42c61bcd2b70025ad671a1580f4ebf7f1c5e54
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guacamole-server/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guacamole-server/package.nix b/pkgs/by-name/gu/guacamole-server/package.nix
index 89634c3bc25a..7c250c47c603 100644
--- a/pkgs/by-name/gu/guacamole-server/package.nix
+++ b/pkgs/by-name/gu/guacamole-server/package.nix
@@ -25,6 +25,16 @@
   nixosTests,
 }:
 
+let
+  # FreeRDP 3 defaults to WITH_ABSOLUTE_PLUGIN_LOAD_PATHS=ON on Linux, which
+  # causes libfreerdp-client3 to look for plugins strictly under its own store
+  # path and ignore LD_LIBRARY_PATH, breaking guac-common-svc (rdpsnd/rdpdr).
+  freerdp' = freerdp.overrideAttrs (old: {
+    cmakeFlags = (old.cmakeFlags or [ ]) ++ [
+      (lib.cmakeBool "WITH_ABSOLUTE_PLUGIN_LOAD_PATHS" false)
+    ];
+  });
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "guacamole-server";
   version = "1.6.0-unstable-2026-08-16";
@@ -55,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cairo
     ffmpeg-headless
-    freerdp
+    freerdp'
     libjpeg_turbo
     libossp_uuid
     libpng
@@ -79,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = ''
-    ln -s ${freerdp}/lib/* $out/lib/
+    ln -s ${freerdp'}/lib/* $out/lib/
     wrapProgram $out/sbin/guacd --prefix LD_LIBRARY_PATH ":" $out/lib
   '';
 
