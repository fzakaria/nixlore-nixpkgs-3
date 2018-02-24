From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zsdcc init: 3.6.0
Date: Sat, 24 Feb 2018 11:10:47 +0000
Message-ID: <35463.patch.5a54ac8f75ae@nixpkgs.nixlore.dev>
In-Reply-To: <35463@nixpkgs.nixlore.dev>
References: <35463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35463/commits/5a54ac8f75ae07af7d3b7d07d30d7109065a4dd8
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sdcc/zsdcc.nix | 47 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  1 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/compilers/sdcc/zsdcc.nix

diff --git a/pkgs/development/compilers/sdcc/zsdcc.nix b/pkgs/development/compilers/sdcc/zsdcc.nix
new file mode 100644
index 000000000000..dccc05565c22
--- /dev/null
+++ b/pkgs/development/compilers/sdcc/zsdcc.nix
@@ -0,0 +1,47 @@
+{ sdcc, fetchzip, ... }:
+# https://www.z88dk.org/wiki/doku.php?id=temp:front#sdcc1
+
+sdcc.overrideAttrs (oldAttrs: rec {
+  name = "zsdcc-${oldAttrs.version}";
+
+  patchrev = "a82f0ac5ed282038ba56ef490e6afcf1c3d38a63";
+
+  patches = [(fetchzip {
+    url = "https://github.com/z88dk/z88dk/raw/${patchrev}/libsrc/_DEVELOPMENT/sdcc_z88dk_patch.zip";
+    sha256 = "0hnf0cyr5cgrv0scr5r5qlj3icdbl55icy6nic9bpz4vmdjpdcx7";
+    # Removing Windows executables.
+    extraPostFetch = ''
+      rm $out/*.exe
+      mkdir -p $out/sdcc
+      mv $out/sdcc-z88dk.patch $out/sdcc'';
+    stripRoot = false;
+  })];
+
+  # we need only Z80
+  configureFlags = [
+      "--disable-mcs51-port"
+      "--disable-z180-port"
+      "--disable-r2k-port"
+      "--disable-r3ka-port"
+      "--disable-gbz80-port"
+      "--disable-tlcs90-port"
+      "--disable-ds390-port"
+      "--disable-ds400-port"
+      "--disable-pic14-port"
+      "--disable-pic16-port"
+      "--disable-hc08-port"
+      "--disable-s08-port"
+      "--disable-stm8-port"
+      "--disable-ucsim"
+      "--disable-device-lib"
+      "--disable-packihx"
+      "--disable-sdcdb"
+      "--disable-sdbinutils"
+      "--disable-non-free"
+    ];
+
+    meta = oldAttrs.meta // {
+      description = "SDCC with z88dk patches";
+      /* maintainers = [ maintainers.genesis ]; */
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 236f8ae64014..eb6363e8a3bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6649,6 +6649,7 @@ with pkgs;
   scalafmt = callPackage ../development/tools/scalafmt { };
 
   sdcc = callPackage ../development/compilers/sdcc { };
+  zsdcc = callPackage ../development/compilers/sdcc/zsdcc.nix { };
 
   serpent = callPackage ../development/compilers/serpent { };
 
