From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] libxml2: Fix cross-building against mingw-w64.
Date: Sun, 12 Apr 2015 06:45:23 +0000
Message-ID: <7334.patch.4041dbbcccaa@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/4041dbbcccaa7eac7b0a158391c9cf52e72bda6a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes undefined references to __imp_xmlFree, which happens due to wrong
linking flags.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/libxml2/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 153096ee45c0..c4ff7dab347d 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -28,6 +28,12 @@ stdenv.mkDerivation (rec {
 
   enableParallelBuilding = true;
 
+  crossAttrs = stdenv.lib.optionalAttrs (stdenv.cross.libc == "msvcrt") {
+    postPatch = ''
+      sed -i 's/LIBXML_STATIC/_WIN32/g' include/libxml/xmlexports.h
+    '';
+  };
+
   meta = {
     homepage = http://xmlsoft.org/;
     description = "An XML parsing library for C";
