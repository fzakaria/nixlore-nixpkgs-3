From: "Andrew Field" <27866671+andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libodb: 2.5 -> 2.6
Date: Tue, 15 Dec 2026 17:21:09 +0000
Message-ID: <602865.patch.eee1f00065de@nixpkgs.nixlore.dev>
In-Reply-To: <602865@nixpkgs.nixlore.dev>
References: <602865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602865/commits/eee1f00065de4febcbfd9d6b222719b8838cbe14
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215172109.Wixhz3xIm6wmfR3yjsxlvY8jRi0p-oL7c1RReX0kbHw@z>

---
 pkgs/by-name/li/libodb/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libodb/package.nix b/pkgs/by-name/li/libodb/package.nix
index 90a42db2b0eb..0a699881996c 100644
--- a/pkgs/by-name/li/libodb/package.nix
+++ b/pkgs/by-name/li/libodb/package.nix
@@ -8,7 +8,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libodb";
-  version = "2.5.0";
+  version = "2.6.0";
 
   outputs = [
     "out"
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://pkg.cppget.org/1/stable/odb/libodb-${finalAttrs.version}.tar.gz";
-    hash = "sha256-cAA4pzxsvq0BESmxUDC3zdP3NRC2h/LEUEgI30IwRBs=";
+    hash = "sha256-2+v3LVCzvCO22vt7JEIlLZ939Lq1Tic91JIgeASOfBo=";
   };
 
   nativeBuildInputs = [ build2 ];
@@ -46,7 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.codesynthesis.com/products/odb/";
     changelog = "https://git.codesynthesis.com/cgit/odb/libodb/tree/NEWS";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ r-burns ];
+    maintainers = with lib.maintainers; [
+      r-burns
+      andrewfield
+    ];
     platforms = lib.platforms.all;
   };
 })
