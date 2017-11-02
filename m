From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ipmicfg: fix style
Date: Thu, 02 Nov 2017 21:21:32 +0000
Message-ID: <31159.patch.da067f40f936@nixpkgs.nixlore.dev>
In-Reply-To: <31159@nixpkgs.nixlore.dev>
References: <31159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31159/commits/da067f40f93693083416d59028e4fa344941e394
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ipmicfg/default.nix | 22 ++++++++++++----------
 pkgs/top-level/all-packages.nix            |  1 +
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/ipmicfg/default.nix b/pkgs/applications/misc/ipmicfg/default.nix
index 92a16656ac90..af67db3f654a 100644
--- a/pkgs/applications/misc/ipmicfg/default.nix
+++ b/pkgs/applications/misc/ipmicfg/default.nix
@@ -1,31 +1,33 @@
-{ stdenv, lib, fetchurl, patchelf, unzip }:
-
-assert stdenv.isLinux;
+{ stdenv, fetchzip }:
 
 stdenv.mkDerivation rec {
   name = "ipmicfg-${version}";
   version = "1.27.0";
   buildVersion = "170620";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "ftp://ftp.supermicro.com/utility/IPMICFG/IPMICFG_${version}_build.${buildVersion}.zip";
-    sha256 = "0mlhrxnkwazq5456csfds6w2z5pv2ksnqnxlv4prp07bwi2bccid";
+    sha256 = "0jr2vih4hzymb62mbqyykwcrjhbhazf6wr1g0cq8ji586i3z3vw5";
   };
 
-  buildInputs = [ unzip ];
   installPhase = ''
-    mkdir -p "$out/opt/ipmicfg"
+    mkdir -p "$out/bin" "$out/opt/ipmicfg"
     cp Linux/64bit/* "$out/opt/ipmicfg"
 
-    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) "$out/opt/ipmicfg/IPMICFG-Linux.x86_64"
-    patchelf --set-rpath "${lib.makeLibraryPath [ stdenv.cc.cc ]}:${stdenv.cc.cc.lib}/lib64" "$out/opt/ipmicfg/IPMICFG-Linux.x86_64"
+    patchelf "$out/opt/ipmicfg/IPMICFG-Linux.x86_64" \
+       --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+       --set-rpath "${stdenv.lib.makeLibraryPath [ stdenv.cc.cc ]}"
 
-    mkdir "$out/bin"
     ln -s "$out/opt/ipmicfg/IPMICFG-Linux.x86_64" "$out/bin/ipmicfg"
   '';
 
+   dontPatchShebangs = true; # There are no scripts and it complains about null bytes.
+
    meta = with stdenv.lib; {
+     description = "Supermicro IPMI configuration tool";
+     homepage = "http://www.supermicro.com/products/nfo/ipmi.cfm";
      license = licenses.unfree;
+     platforms = [ "x86_64-linux" ];
      maintainers = with maintainers; [ sorki ];
    };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5886b7574933..908b0dc75ecd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2740,6 +2740,7 @@ with pkgs;
   ipmiutil = callPackage ../tools/system/ipmiutil {};
 
   ipmicfg = callPackage ../applications/misc/ipmicfg {};
+
   ipmiview = callPackage ../applications/misc/ipmiview {};
 
   ipcalc = callPackage ../tools/networking/ipcalc {};
