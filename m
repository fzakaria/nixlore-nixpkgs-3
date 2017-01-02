From: "Maurizio Di Pietro" <dc1mdp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Added "chase" a symlink chaser
Date: Mon, 02 Jan 2017 17:06:26 +0000
Message-ID: <21590.patch.fa68a26ed9ee@nixpkgs.nixlore.dev>
In-Reply-To: <21590@nixpkgs.nixlore.dev>
References: <21590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21590/commits/fa68a26ed9ee024bd56b6a8e16df14df337c61e5
X-GitHub-Login: polyrod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/chase/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  4 ++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/system/chase/default.nix

diff --git a/pkgs/tools/system/chase/default.nix b/pkgs/tools/system/chase/default.nix
new file mode 100644
index 000000000000..0085565fec7d
--- /dev/null
+++ b/pkgs/tools/system/chase/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl ,pkgconfig, libatomic_ops , boehmgc , ... }:
+
+stdenv.mkDerivation rec {
+  name = "chase_0.5.2.orig";
+
+  buildInputs = [ pkgconfig libatomic_ops boehmgc ] ;
+  src = fetchurl {
+    url = "http://ftp.stw-bonn.de/debian/pool/main/c/chase/${name}.tar.gz";
+    sha256 = "68d95c2d4dc45553b75790fcea4413b7204a2618dff148116ca9bdb0310d737f";
+  };
+
+  doCheck = true;
+  makeFlags = [ "-e" ];
+  makeFlagsArray="LIBS=-lgc";
+
+  meta = {
+    description = "Follow a symlink and print out its target file";
+    longDescription = ''
+      A commandline program that chases symbolic filesystems links to the original file
+    '';
+    homepage = "https://qa.debian.org/developer.php?login=rotty%40debian.org";
+    license = stdenv.lib.licenses.gpl2Plus;
+    maintainers = [ "Maurizio Di Pietro" ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2de21fe90068..5609e5c931f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4359,6 +4359,10 @@ in
 
   which = callPackage ../tools/system/which { };
 
+  chase = callPackage ../tools/system/chase {
+    inherit boehmgc;
+  };
+
   wicd = callPackage ../tools/networking/wicd { };
 
   wipe = callPackage ../tools/security/wipe { };
