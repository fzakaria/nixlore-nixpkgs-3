From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpich2: cleanup, rename to mpich
Date: Mon, 06 Aug 2018 13:34:14 +0000
Message-ID: <44555.patch.87925f0ba6f9@nixpkgs.nixlore.dev>
In-Reply-To: <44555@nixpkgs.nixlore.dev>
References: <44555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44555/commits/87925f0ba6f9056fb8385112cdcb75ad5bae3571
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* mpich2 -> mpich
* remove slurm dependency
* use most recent gfortran
* turn enableParallelBulding on
* ensure mpi[cc,cxx,fort] uses default compilers it was built with
---
 pkgs/development/libraries/mpich/default.nix  | 54 +++++++++++++++++++
 pkgs/development/libraries/mpich2/default.nix | 48 -----------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 +-
 4 files changed, 56 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/development/libraries/mpich/default.nix
 delete mode 100644 pkgs/development/libraries/mpich2/default.nix

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
new file mode 100644
index 000000000000..05094b2f9839
--- /dev/null
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -0,0 +1,54 @@
+{ stdenv, fetchurl, perl, gfortran
+,  openssh, hwloc
+} :
+
+stdenv.mkDerivation  rec {
+  name = "mpich-${version}";
+  version = "3.2.1";
+
+  src = fetchurl {
+    url = "https://www.mpich.org/static/downloads/${version}/mpich-${version}.tar.gz";
+    sha256 = "1w9h4g7d46d9l5jbcyfxpaqzpjrc5hyvr9d0ns7278psxpr3pdax";
+  };
+
+  configureFlags = [
+    "--enable-shared"
+    "--enable-sharedlib"
+  ];
+
+  enableParallelBuilding = true;
+
+  buildInputs = [ perl gfortran openssh hwloc ];
+
+  doCheck = true;
+
+  preFixup = ''
+    # /tmp/nix-build... ends up in the RPATH, fix it manually
+    for entry in $out/bin/mpichversion $out/bin/mpivars; do
+      echo "fix rpath: $entry"
+      patchelf --set-rpath "$out/lib" $entry
+    done
+
+    # Ensure the default compilers are the ones mpich was built with
+    sed -i 's:CC="gcc":CC=${stdenv.cc}/bin/gcc:' $out/bin/mpicc
+    sed -i 's:CXX="g++":CXX=${stdenv.cc}/bin/g++:' $out/bin/mpicxx
+    sed -i 's:FC="gfortran":FC=${gfortran}/bin/gfortran:' $out/bin/mpifort
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Implementation of the Message Passing Interface (MPI) standard";
+
+    longDescription = ''
+      MPICH2 is a free high-performance and portable implementation of
+      the Message Passing Interface (MPI) standard, both version 1 and
+      version 2.
+    '';
+    homepage = http://www.mcs.anl.gov/mpi/mpich2/;
+    license = {
+      url = http://git.mpich.org/mpich.git/blob/a385d6d0d55e83c3709ae851967ce613e892cd21:/COPYRIGHT;
+      fullName = "MPICH license (permissive)";
+    };
+    maintainers = [ maintainers.markuskowa ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/mpich2/default.nix b/pkgs/development/libraries/mpich2/default.nix
deleted file mode 100644
index b5a36c184ff7..000000000000
--- a/pkgs/development/libraries/mpich2/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ stdenv, fetchurl, perl, gfortran
-, slurm, openssh, hwloc
-} :
-
-stdenv.mkDerivation  rec {
-  name = "mpich-${version}";
-  version = "3.2.1";
-
-  src = fetchurl {
-    url = "https://www.mpich.org/static/downloads/${version}/mpich-${version}.tar.gz";
-    sha256 = "1w9h4g7d46d9l5jbcyfxpaqzpjrc5hyvr9d0ns7278psxpr3pdax";
-  };
-
-  configureFlags = [
-    "--enable-shared"
-    "--enable-sharedlib"
-  ];
-
-  buildInputs = [ perl gfortran slurm openssh hwloc ];
-
-  doCheck = true;
-
-  preFixup = ''
-    # /tmp/nix-build... ends up in the RPATH, fix it manually
-    for entry in $out/bin/mpichversion $out/bin/mpivars; do
-      echo "fix rpath: $entry"
-      patchelf --set-rpath "$out/lib" $entry
-    done
-  '';
-
-
-  meta = with stdenv.lib; {
-    description = "Implementation of the Message Passing Interface (MPI) standard";
-
-    longDescription = ''
-      MPICH2 is a free high-performance and portable implementation of
-      the Message Passing Interface (MPI) standard, both version 1 and
-      version 2.
-    '';
-    homepage = http://www.mcs.anl.gov/mpi/mpich2/;
-    license = {
-      url = http://git.mpich.org/mpich.git/blob/a385d6d0d55e83c3709ae851967ce613e892cd21:/COPYRIGHT;
-      fullName = "MPICH license (permissive)";
-    };
-    maintainers = [ maintainers.markuskowa ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3663f6e9798a..ece6c03e168a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -171,6 +171,7 @@ mapAliases ({
   mlt-qt5 = libsForQt5.mlt;  # added 2015-12-19
   mobile_broadband_provider_info = mobile-broadband-provider-info; # added 2018-02-25
   module_init_tools = kmod; # added 2016-04-22
+  mpich2 = mpich;  # added 2018-08-06
   msf = metasploit; # added 2018-04-25
   mssys = ms-sys; # added 2015-12-13
   multipath_tools = multipath-tools;  # added 2016-01-21
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac6a89201f91..99dd1842d97b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11071,9 +11071,7 @@ with pkgs;
 
   libmpc = callPackage ../development/libraries/libmpc { };
 
-  mpich2 = callPackage ../development/libraries/mpich2 {
-    gfortran = gfortran5;
-  };
+  mpich = callPackage ../development/libraries/mpich { };
 
   mstpd = callPackage ../os-specific/linux/mstpd { };
 
