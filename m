From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zsdcc: init at Unstable-20180224
Date: Sat, 24 Feb 2018 11:10:48 +0000
Message-ID: <35463.patch.09e10d0b9ff7@nixpkgs.nixlore.dev>
In-Reply-To: <35463@nixpkgs.nixlore.dev>
References: <35463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35463/commits/09e10d0b9ff70c5dd4cc36fa661e9970ab913d69
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sdcc/zsdcc.nix | 40 +++++++++++++----------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/compilers/sdcc/zsdcc.nix b/pkgs/development/compilers/sdcc/zsdcc.nix
index dccc05565c22..0cac4de9036e 100644
--- a/pkgs/development/compilers/sdcc/zsdcc.nix
+++ b/pkgs/development/compilers/sdcc/zsdcc.nix
@@ -1,21 +1,25 @@
-{ sdcc, fetchzip, ... }:
+{ stdenv, sdcc, fetchFromGitHub, ... }:
 # https://www.z88dk.org/wiki/doku.php?id=temp:front#sdcc1
+# https://github.com/z88dk/z88dk/blob/master/src/zsdcc/readme.md
 
 sdcc.overrideAttrs (oldAttrs: rec {
-  name = "zsdcc-${oldAttrs.version}";
+  version = "20180224";
+  name = "zsdcc-Unstable-${version}"; # ${oldAttrs.version}
 
-  patchrev = "a82f0ac5ed282038ba56ef490e6afcf1c3d38a63";
+  meta = oldAttrs.meta // {
+    description = "SDCC with z88dk patches";
+    maintainers = with stdenv.lib.maintainers; [ genesis ];
+  };
+
+  src = fetchFromGitHub {
+    owner = "z88dk";
+    repo = "zsdcc";
+    rev = "f914e938ee8bf7849d9b0883206a67c7b9dcc560";
+    sha256 = "04q750q3y3hl2wilapwhiwrz6i4sl8p76jiy64520cyr71rbf0vh";
+  };
 
-  patches = [(fetchzip {
-    url = "https://github.com/z88dk/z88dk/raw/${patchrev}/libsrc/_DEVELOPMENT/sdcc_z88dk_patch.zip";
-    sha256 = "0hnf0cyr5cgrv0scr5r5qlj3icdbl55icy6nic9bpz4vmdjpdcx7";
-    # Removing Windows executables.
-    extraPostFetch = ''
-      rm $out/*.exe
-      mkdir -p $out/sdcc
-      mv $out/sdcc-z88dk.patch $out/sdcc'';
-    stripRoot = false;
-  })];
+  preConfigure = "cd sdcc";
+  makeFlags = [ "sdcc-cc" ];
 
   # we need only Z80
   configureFlags = [
@@ -36,12 +40,12 @@ sdcc.overrideAttrs (oldAttrs: rec {
       "--disable-device-lib"
       "--disable-packihx"
       "--disable-sdcdb"
-      "--disable-sdbinutils"
       "--disable-non-free"
     ];
 
-    meta = oldAttrs.meta // {
-      description = "SDCC with z88dk patches";
-      /* maintainers = [ maintainers.genesis ]; */
-  };
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/sdcpp $out/bin/zsdcpp
+    cp bin/sdcc  $out/bin/zsdcc
+  '';
 })
