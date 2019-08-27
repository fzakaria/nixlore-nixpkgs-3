From: =?utf-8?q?Milan_P=C3=A4ssler?= <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nvramtool: 4.8.1 -> 4.10
Date: Tue, 27 Aug 2019 06:52:23 +0000
Message-ID: <67547.patch.1747cd2303ed@nixpkgs.nixlore.dev>
In-Reply-To: <67547@nixpkgs.nixlore.dev>
References: <67547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67547/commits/1747cd2303edea1a4bdcc21dad752b06b6fd8214
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nvramtool/default.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/misc/nvramtool/default.nix b/pkgs/tools/misc/nvramtool/default.nix
index fdce7076661a..9326d7d96f71 100644
--- a/pkgs/tools/misc/nvramtool/default.nix
+++ b/pkgs/tools/misc/nvramtool/default.nix
@@ -1,13 +1,12 @@
-{ stdenv, fetchgit, iasl, flex, bison }:
+{ stdenv, fetchurl, iasl, flex, bison }:
 
 stdenv.mkDerivation rec {
-  name = "nvramtool-${version}";
-  version = "4.8.1";
+  pname = "nvramtool";
+  version = "4.10";
 
-  src = fetchgit {
-    url = "http://review.coreboot.org/p/coreboot";
-    rev = "refs/tags/${version}";
-    sha256 = "0nrf840jg4fn38zcnz1r10w2yfpvrk1nvsrnbbgdbgkmpjxz0zw9";
+  src = fetchurl {
+    url = "https://coreboot.org/releases/coreboot-${version}.tar.xz";
+    sha256 = "1jsiz17afi2lqg1jv6lsl8s05w7vr7iwgg86y2qp369hcz6kcwfa";
   };
 
   nativeBuildInputs = [ flex bison ];
@@ -16,16 +15,16 @@ stdenv.mkDerivation rec {
   buildPhase = ''
     export LEX=${flex}/bin/flex
     make -C util/nvramtool
-    '';
+  '';
 
   installPhase = ''
     mkdir -p $out/bin
     cp util/nvramtool/nvramtool $out/bin
-    '';
+  '';
 
   meta = with stdenv.lib; {
-    description = "utility for reading/writing coreboot parameters and displaying information from the coreboot table in CMOS/NVRAM";
-    homepage = https://www.coreboot.org/Nvramtool;
+    description = "Read/write coreboot parameters and display information from the coreboot table in CMOS/NVRAM";
+    homepage = "https://www.coreboot.org/Nvramtool";
     license = licenses.gpl2;
     maintainers = [ maintainers.cryptix ];
     platforms = platforms.linux;
