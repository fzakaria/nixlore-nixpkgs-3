From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add radeontop: monitor utilization of AMD Radeon GPUs
Date: Sat, 03 Jan 2015 05:30:40 +0000
Message-ID: <5540.patch.c6cfc70393dc@nixpkgs.nixlore.dev>
In-Reply-To: <5540@nixpkgs.nixlore.dev>
References: <5540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5540/commits/c6cfc70393dc7257bf4d66fcae25942795c3c35e
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/radeontop/default.nix | 31 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/os-specific/linux/radeontop/default.nix

diff --git a/pkgs/os-specific/linux/radeontop/default.nix b/pkgs/os-specific/linux/radeontop/default.nix
new file mode 100644
index 000000000000..c8245f784828
--- /dev/null
+++ b/pkgs/os-specific/linux/radeontop/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchgit, gettext, libdrm, ncurses, pkgconfig, xlibs }:
+
+stdenv.mkDerivation rec {
+  version = "0.8-6-g5ddd37b";
+  name = "radeontop-${version}";
+
+  src = fetchgit {
+    url = git://github.com/clbr/radeontop.git;
+    rev = "5ddd37bee0476ebf51e9f58edf814c366339d8a6";
+    sha256 = "6fabfe17ab5968a32aeeffac0891ba6dd65245705e3657019ff28728cfdb605b";
+  };
+
+  buildInputs = [ gettext libdrm ncurses pkgconfig xlibs.libpciaccess ];
+
+  makeFlagsArray = "PREFIX=$(out)";
+
+  meta = with stdenv.lib; {
+    description = "Monitor utilization of AMD Radeon R600 and later GPUs";
+    longDescription = ''
+      View GPU utilization, both for the total activity percent and individual
+      blocks. Supports R600 and later cards: even Southern Islands should work.
+      Works with both the open drivers and AMD Catalyst. Total GPU utilization
+      is also valid for OpenCL loads; the other blocks are only useful for GL
+      loads. Requires root rights or other permissions to /dev/mem.
+    '';
+    homepage = https://github.com/clbr/radeontop;
+    license = with licenses; gpl3;
+    platforms = with platforms; linux;
+    maintainers = with maintainers; [ nckx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9326b4410b7d..267e69b1743a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8659,6 +8659,8 @@ let
 
   radeontools = callPackage ../os-specific/linux/radeontools { };
 
+  radeontop = callPackage ../os-specific/linux/radeontop { };
+
   raspberrypifw = callPackage ../os-specific/linux/firmware/raspberrypi {};
 
   regionset = callPackage ../os-specific/linux/regionset { };
