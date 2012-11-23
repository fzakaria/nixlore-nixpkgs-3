From: "Badi' Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update based on comments to pull request
Date: Fri, 23 Nov 2012 02:59:18 +0000
Message-ID: <193.patch.7bdcb521b27b@nixpkgs.nixlore.dev>
In-Reply-To: <193@nixpkgs.nixlore.dev>
References: <193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193/commits/7bdcb521b27b460c3c1a8fac327bffae3f72be7a
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../molecular-dynamics/gromacs/4.5.5.nix      | 26 ----------
 .../molecular-dynamics/gromacs/default.nix    | 49 ++++++++++++++++++-
 .../molecular-dynamics/gromacs/meta.nix       | 27 ----------
 pkgs/top-level/all-packages.nix               |  4 +-
 4 files changed, 50 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/science/molecular-dynamics/gromacs/4.5.5.nix
 delete mode 100644 pkgs/applications/science/molecular-dynamics/gromacs/meta.nix

diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/4.5.5.nix b/pkgs/applications/science/molecular-dynamics/gromacs/4.5.5.nix
deleted file mode 100644
index 0cb9b4c2c65c..000000000000
--- a/pkgs/applications/science/molecular-dynamics/gromacs/4.5.5.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-
-{ stdenv, fetchurl, cmake,
-  singlePrec ? true,
-  fftw
-}:
-
-
-let meta = import ./meta.nix;
-in
-
-stdenv.mkDerivation {
-    name = "gromacs-4.5.5";
-
-    src = fetchurl {
-        url = "ftp://ftp.gromacs.org/pub/gromacs/gromacs-4.5.5.tar.gz";
-	md5 = "6a87e7cdfb25d81afa9fea073eb28468";
-    };
-
-    buildInputs = [cmake fftw];
-
-    cmakeFlags = ''
-      ${if singlePrec then "-DGMX_DOUBLE=OFF" else "-DGMX_DOUBLE=ON -DGMX_DEFAULT_SUFFIX=OFF"}
-    '';
-
-    inherit meta;
-}
diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
index ac5628bcdf87..d6fe326a9d17 100644
--- a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
@@ -1,2 +1,49 @@
 
-import ./4.5.5.nix
+{ stdenv, fetchurl, cmake,
+  singlePrec ? true,
+  fftw
+}:
+
+
+let meta = import ./meta.nix;
+in
+
+stdenv.mkDerivation {
+  name = "gromacs-4.5.5";
+
+  src = fetchurl {
+    url = "ftp://ftp.gromacs.org/pub/gromacs/gromacs-4.5.5.tar.gz";
+    md5 = "6a87e7cdfb25d81afa9fea073eb28468";
+  };
+
+  buildInputs = [cmake fftw];
+
+  cmakeFlags = ''
+    ${if singlePrec then "-DGMX_DOUBLE=OFF" else "-DGMX_DOUBLE=ON -DGMX_DEFAULT_SUFFIX=OFF"}
+  '';
+
+  meta = {
+    homepage    = "http://www.gromacs.org";
+    licence     = "GPLv2";
+    description = "The GROMACS molecular dynamics software package";
+    longDescription = ''
+      GROMACS is a versatile package to perform molecular dynamics,
+      i.e. simulate the Newtonian equations of motion for systems
+      with hundreds to millions of particles.
+
+      It is primarily designed for biochemical molecules like
+      proteins, lipids and nucleic acids that have a lot of
+      complicated bonded interactions, but since GROMACS is
+      extremely fast at calculating the nonbonded interactions (that
+      usually dominate simulations) many groups are also using it
+      for research on non-biological systems, e.g. polymers.
+
+      GROMACS supports all the usual algorithms you expect from a
+      modern molecular dynamics implementation, (check the online
+      reference or manual for details), but there are also quite a
+      few features that make it stand out from the competition.
+
+	See: http://www.gromacs.org/About_Gromacs for details.
+    '';
+  };
+}
diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/meta.nix b/pkgs/applications/science/molecular-dynamics/gromacs/meta.nix
deleted file mode 100644
index fa6a041f7195..000000000000
--- a/pkgs/applications/science/molecular-dynamics/gromacs/meta.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-
-
-
-meta = {
-  homepage    = "www.gromacs.org";
-  licence     = "GPLv2";
-  description = "The GROMACS molecular dynamics software package";
-  longDescription = ''
-    GROMACS is a versatile package to perform molecular dynamics,
-    i.e. simulate the Newtonian equations of motion for systems
-    with hundreds to millions of particles.
-
-	It is primarily designed for biochemical molecules like
-	proteins, lipids and nucleic acids that have a lot of
-	complicated bonded interactions, but since GROMACS is
-	extremely fast at calculating the nonbonded interactions (that
-	usually dominate simulations) many groups are also using it
-	for research on non-biological systems, e.g. polymers.
-
-	GROMACS supports all the usual algorithms you expect from a
-	modern molecular dynamics implementation, (check the online
-	reference or manual for details), but there are also quite a
-	few features that make it stand out from the competition.
-
-	See: www.gromacs.org/About_Gromacs
-  '';
-};
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78dc5c8776eb..342b7e7af9cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8668,11 +8668,11 @@ let
     cmake = cmakeCurses;
   };
 
-  gromacsDouble = callPackage ../applications/science/molecular-dynamics/gromacs {
+  gromacsDouble = lowPrio (callPackage ../applications/science/molecular-dynamics/gromacs {
     singlePrec = false;
     fftw = fftw;
     cmake = cmakeCurses;
-  };
+  });
 
   ### SCIENCE/LOGIC
 
