From: =?utf-8?q?Milan_P=C3=A4ssler?= <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] intelmetool: 4.8.1 -> 4.10
Date: Tue, 27 Aug 2019 06:52:22 +0000
Message-ID: <67547.patch.2fc882bbcaff@nixpkgs.nixlore.dev>
In-Reply-To: <67547@nixpkgs.nixlore.dev>
References: <67547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67547/commits/2fc882bbcaff9cf421d7f3c5e2057dba0d023189
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/intelmetool/default.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/misc/intelmetool/default.nix b/pkgs/tools/misc/intelmetool/default.nix
index 66378e457a26..2abac2d61590 100644
--- a/pkgs/tools/misc/intelmetool/default.nix
+++ b/pkgs/tools/misc/intelmetool/default.nix
@@ -1,30 +1,28 @@
-{ stdenv, fetchgit, zlib, pciutils }:
+{ stdenv, fetchurl, zlib, pciutils }:
 
 stdenv.mkDerivation rec {
-  name = "intelmetool-${version}";
-  version = "4.8.1";
+  pname = "intelmetool";
+  version = "4.10";
 
-  src = fetchgit {
-    url = "https://review.coreboot.org/coreboot.git";
-    rev = version;
-    sha256 = "1gjisy9b7vgzjvy1fwaqhq3589yd59kkylv7apjmg5r2b3dv4zvr";
-    fetchSubmodules = false;
+  src = fetchurl {
+    url = "https://coreboot.org/releases/coreboot-${version}.tar.xz";
+    sha256 = "1jsiz17afi2lqg1jv6lsl8s05w7vr7iwgg86y2qp369hcz6kcwfa";
   };
 
   buildInputs = [ zlib pciutils ];
 
   buildPhase = ''
     make -C util/intelmetool
-    '';
+  '';
 
   installPhase = ''
     mkdir -p $out/bin
     cp util/intelmetool/intelmetool $out/bin
-    '';
+  '';
 
   meta = with stdenv.lib; {
     description = "Dump interesting things about Management Engine";
-    homepage = https://www.coreboot.org/Nvramtool;
+    homepage = "https://www.coreboot.org";
     license = licenses.gpl2;
     maintainers = [ maintainers.gnidorah ];
     platforms = platforms.linux;
