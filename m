From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conda: init at miniconda 4.3.11
Date: Wed, 07 Jun 2017 09:27:02 +0000
Message-ID: <26443.patch.8a5b426f8fb8@nixpkgs.nixlore.dev>
In-Reply-To: <26443@nixpkgs.nixlore.dev>
References: <26443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26443/commits/8a5b426f8fb863cbe1a144e0caf107ef3b5fe9c1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/conda/default.nix            | 119 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 121 insertions(+)
 create mode 100644 pkgs/development/interpreters/conda/default.nix

diff --git a/pkgs/development/interpreters/conda/default.nix b/pkgs/development/interpreters/conda/default.nix
new file mode 100644
index 000000000000..66c7c79e2826
--- /dev/null
+++ b/pkgs/development/interpreters/conda/default.nix
@@ -0,0 +1,119 @@
+{ lib
+, pkgs
+# Conda installs it's packages and environments under this directory
+, installationPath ? "~/.conda"
+}:
+
+# How to use this package?
+#
+# $ nix-env -iA conda
+#
+# will install the tool `load-conda-shell`.
+#
+# $ load-conda-shell
+#
+# will load a subshell that loads this environment.
+#
+# $ conda-install
+#
+# will install conda in `installationPath`.
+#
+# Now you can install packages with
+#
+# $ conda install spyder
+#
+# or use conda environments with
+#
+# $ conda-env
+#
+# When you're done, exit this environment.
+# Next time, just run `load-conda-shell` again.
+
+let
+
+  meta = {
+    description = "Conda is a package manager for Python";
+    platforms = lib.platforms.linux;
+  };
+
+  # Downloaded Miniconda installer
+  minicondaScript = pkgs.stdenv.mkDerivation rec {
+    name = "miniconda-${version}";
+    version = "4.3.11";
+    src = pkgs.fetchurl {
+      url = "https://repo.continuum.io/miniconda/Miniconda3-${version}-Linux-x86_64.sh";
+      sha256 = "1f2g8x1nh8xwcdh09xcra8vd15xqb5crjmpvmc2xza3ggg771zmr";
+    };
+    # Nothing to unpack.
+    unpackPhase = "true";
+    # Rename the file so it's easier to use. The file needs to have .sh ending
+    # because the installation script does some checks based on that assumption.
+    installPhase = ''
+      mkdir -p $out/bin
+      cp $src $out/bin/miniconda.sh
+    '';
+    # Add executable mode here after the fixup phase so that no patching will be
+    # done by nix because we want to use this miniconda installer in the FHS
+    # user env.
+    fixupPhase = ''
+      chmod +x $out/bin/miniconda.sh
+    '';
+
+    inherit meta;
+  };
+
+  # Wrap miniconda installer so that it is non-interactive and installs into the
+  # path specified by installationPath
+  conda = pkgs.runCommand "conda-install"
+    { buildInputs = [ pkgs.makeWrapper minicondaScript ]; }
+    ''
+      mkdir -p $out/bin
+      makeWrapper                            \
+        ${minicondaScript}/bin/miniconda.sh      \
+        $out/bin/conda-install               \
+        --add-flags "-p ${installationPath}" \
+        --add-flags "-b"
+    '';
+in
+(
+  pkgs.buildFHSUserEnv {
+    name = "load-conda-shell";
+    targetPkgs = pkgs: (
+      with pkgs; [
+
+        conda
+
+        # Add here libraries that Conda packages require but aren't provided by
+        # Conda because it assumes that the system has them.
+        #
+        # For instance, for IPython, these can be found using:
+        # `LD_DEBUG=libs ipython --pylab`
+        xorg.libSM
+        xorg.libICE
+        xorg.libXrender
+        libselinux
+
+        # Just in case one installs a package with pip instead of conda and pip
+        # needs to compile some C sources
+        gcc
+
+        # Add any other packages here, for instance:
+        emacs
+        git
+
+      ]
+    );
+    profile = ''
+      # Add conda to PATH
+      export PATH=${installationPath}/bin:$PATH
+      # Paths for gcc if compiling some C sources with pip
+      export NIX_CFLAGS_COMPILE="-I${installationPath}/include"
+      export NIX_CFLAGS_LINK="-L${installationPath}lib"
+      # Some other required environment variables
+      export FONTCONFIG_FILE=/etc/fonts/fonts.conf
+      export QTCOMPOSE=${pkgs.xorg.libX11}/share/X11/locale
+    '';
+
+    inherit meta;
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9fbad23713d6..70de800118e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6204,6 +6204,8 @@ with pkgs;
   };
   purePackages = recurseIntoAttrs (callPackage ./pure-packages.nix {});
 
+  conda = callPackage ../development/interpreters/conda { };
+
   # Python interpreters. All standard library modules are included except for tkinter, which is
   # available as `pythonPackages.tkinter` and can be used as any other Python package.
   python = python2;
