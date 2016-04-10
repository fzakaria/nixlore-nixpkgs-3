From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] silo: init at 4.10.2
Date: Sun, 10 Apr 2016 13:27:17 +0000
Message-ID: <14570.patch.1d698b558104@nixpkgs.nixlore.dev>
In-Reply-To: <14570@nixpkgs.nixlore.dev>
References: <14570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14570/commits/1d698b558104fcf71819090b05bd1fcdbd06a926
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/silo/default.nix | 30 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/silo/default.nix

diff --git a/pkgs/development/libraries/silo/default.nix b/pkgs/development/libraries/silo/default.nix
new file mode 100644
index 000000000000..420d704792d2
--- /dev/null
+++ b/pkgs/development/libraries/silo/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl
+, mpich2, hdf5
+, gfortran
+, readline
+, python, zlib
+}:
+
+stdenv.mkDerivation rec {
+  name = "silo-${version}";
+
+  version = "4.10.2";
+
+  src = fetchurl {
+    url = "https://wci.llnl.gov/content/assets/docs/simulation/computer-codes/silo/silo-4.10.2/silo-4.10.2-bsd.tar.gz";
+    sha256 = "03hl40dy15n23mzsvpsfz0fs7ipnl8axwvws861nwrdl3vy1v42b";
+  };
+
+  configureFlags = [
+    "--with-hdf=${hdf5}/include,${hdf5}/lib"
+    "--enable-pythonmodule"
+  ];
+
+  buildInputs = [ mpich2 hdf5 gfortran readline python zlib ];
+
+  meta = {
+    homePage = "https://wci.llnl.gov/simulation/computer-codes/silo";
+    description = "A Mesh and Field I/O Library and Scientific Database";
+    license = "Copyright (c) 1994-2010, Lawrence Livermore National Security, LLC. All rights reserved. (https://wci.llnl.gov/simulation/computer-codes/silo/legacy_license)";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5c5f812880e..c705c771718c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13664,6 +13664,8 @@ in
     gtk = gtk3;
   };
 
+  silo = callPackage ../development/libraries/silo { };
+
   simple-scan = callPackage ../applications/graphics/simple-scan { };
 
   siproxd = callPackage ../applications/networking/siproxd { };
