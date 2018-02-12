From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Code review updates
Date: Mon, 12 Feb 2018 05:11:48 +0000
Message-ID: <34872.patch.1a0ec6b3748c@nixpkgs.nixlore.dev>
In-Reply-To: <34872@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872/commits/1a0ec6b3748cb411452650a98f992766960b94d7
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Overlay-friendly extraPkgs list for FHS customization
- Update maintainers
- Simplify installer script download significantly
- Explicitly mention packages used, instead of pkgs
---
 .../interpreters/conda/default.nix            | 71 ++++++-------------
 1 file changed, 22 insertions(+), 49 deletions(-)

diff --git a/pkgs/development/interpreters/conda/default.nix b/pkgs/development/interpreters/conda/default.nix
index 6fb5cc2159ca..4589cfcec880 100644
--- a/pkgs/development/interpreters/conda/default.nix
+++ b/pkgs/development/interpreters/conda/default.nix
@@ -1,7 +1,17 @@
 { lib
-, pkgs
+, stdenv
+, fetchurl
+, runCommand
+, makeWrapper
+, buildFHSUserEnv
+, libselinux
+, xorg
 # Conda installs its packages and environments under this directory
 , installationPath ? "~/.conda"
+# Conda manages most pkgs itself, but expects a few to be on the system.
+, condaDeps ? [ stdenv.cc xorg.libSM xorg.libICE xorg.libXrender libselinux ]
+# Any extra nixpkgs you'd like available in the FHS env for Conda to use
+, extraPkgs ? [ ]
 }:
 
 # How to use this package?
@@ -18,64 +28,28 @@
 # $ conda-shell
 # $ conda install spyder
 let
-  minicondaInstaller = pkgs.stdenv.mkDerivation rec {
-    name = "miniconda3-${version}";
-    version = "4.3.31";
-    src = pkgs.fetchurl {
+  version = "4.3.31";
+  src = fetchurl {
       url = "https://repo.continuum.io/miniconda/Miniconda3-${version}-Linux-x86_64.sh";
       sha256 = "1rklq81s9v7xz1q0ha99w2sl6kyc5vhk6b21cza0jr3b8cgz0lam";
-    };
-    # Nothing to unpack.
-    unpackPhase = "true";
-    # Rename the file so it's easier to use. The file needs to have .sh ending
-    # because the installation script does some checks based on that assumption.
-    installPhase = ''
-      mkdir -p $out/bin
-      cp $src $out/bin/miniconda3.sh
-    '';
-    # Add executable mode here after the fixup phase so that no patching will be
-    # done by nix because we want to use this miniconda installer in the FHS
-    # user env.
-    fixupPhase = ''
-      chmod +x $out/bin/miniconda3.sh
-    '';
   };
 
-  # Wrap miniconda installer so that it is non-interactive and installs into the
-  # path specified by installationPath
-  conda = pkgs.runCommand "conda-install"
-    { buildInputs = [ pkgs.makeWrapper minicondaInstaller ]; }
+  conda = runCommand "conda-install" { buildInputs = [ makeWrapper ]; }
     ''
       mkdir -p $out/bin
+      cp ${src} $out/bin/miniconda-installer.sh
+      chmod +x $out/bin/miniconda-installer.sh
+
       makeWrapper                            \
-        ${minicondaInstaller}/bin/miniconda3.sh      \
+        $out/bin/miniconda-installer.sh      \
         $out/bin/conda-install               \
         --add-flags "-p ${installationPath}" \
         --add-flags "-b"
     '';
 in
-(
-  pkgs.buildFHSUserEnv {
+  buildFHSUserEnv {
     name = "conda-shell";
-    targetPkgs = pkgs: (
-      with pkgs; [
-        conda
-
-        # Add here libraries that Conda packages require but aren't provided by
-        # Conda because it assumes that the system has them.
-        #
-        # For instance, for IPython, these can be found using:
-        # `LD_DEBUG=libs ipython --pylab`
-        xorg.libSM
-        xorg.libICE
-        xorg.libXrender
-        libselinux
-
-        # Just in case one installs a package with pip instead of conda and pip
-        # needs to compile some C sources
-        gcc
-      ]
-    );
+    targetPkgs = pkgs: (builtins.concatLists [ [ conda ] condaDeps extraPkgs]);
     profile = ''
       # Add conda to PATH
       export PATH=${installationPath}/bin:$PATH
@@ -84,7 +58,7 @@ in
       export NIX_CFLAGS_LINK="-L${installationPath}lib"
       # Some other required environment variables
       export FONTCONFIG_FILE=/etc/fonts/fonts.conf
-      export QTCOMPOSE=${pkgs.xorg.libX11}/share/X11/locale
+      export QTCOMPOSE=${xorg.libX11}/share/X11/locale
     '';
 
     meta = {
@@ -92,7 +66,6 @@ in
       homepage = https://conda.io/;
       platforms = lib.platforms.linux;
       license = lib.licenses.bsd3;
-      maintainers = with lib.maintainers; [ jluttine fridh bhipple ];
+      maintainers = with lib.maintainers; [ jluttine bhipple ];
     };
   }
-)
