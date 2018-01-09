From: "Augustin Borsu" <a.borsu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jupyterKernel: init no version
Date: Tue, 09 Jan 2018 21:32:30 +0000
Message-ID: <33673.patch.cec28b1b7b61@nixpkgs.nixlore.dev>
In-Reply-To: <33673@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673/commits/cec28b1b7b61c928204e2aed4ba33766b2336816
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a meta package for creating a jupyter notebook
kernel definition folder. It must be used in conjunction
with jupyter or jupyterhub to make different environements
availables.
---
 .../misc/jupyterKernels/default.nix           | 76 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/misc/jupyterKernels/default.nix

diff --git a/pkgs/development/misc/jupyterKernels/default.nix b/pkgs/development/misc/jupyterKernels/default.nix
new file mode 100644
index 000000000000..c43bde6f4f6c
--- /dev/null
+++ b/pkgs/development/misc/jupyterKernels/default.nix
@@ -0,0 +1,76 @@
+{ lib, pkgs, stdenv}:
+
+let
+
+  defaultKernelDefinition = {
+    python3 = let
+      env = (pkgs.python3.withPackages (pythonPackages: with pythonPackages; [
+              ipykernel
+              pandas
+              scikitlearn
+            ]));
+    in {
+      displayName = "Python 3";
+      argv = [
+        "${env.interpreter}"
+        "-m"
+        "ipykernel_launcher"
+        "-f"
+        "{connection_file}"
+      ];
+      language = "python";
+      logo32 = "${env.sitePackages}/ipykernel/resources/logo-32x32.png";
+      logo64 = "${env.sitePackages}/ipykernel/resources/logo-64x64.png";
+    };
+  };
+
+in
+{
+  defaultKernelDefinition = defaultKernelDefinition;
+  create = { kernelDefinitions ?  defaultKernelDefinition }:
+  with lib; stdenv.mkDerivation rec {
+    name = "jupyter-kernels";
+
+    src = "/dev/null";
+
+    unpackCmd ="mkdir jupyter_kernels";
+
+    installPhase =  ''
+        mkdir kernels
+
+        ${concatStringsSep "\n" (mapAttrsToList (kernelName: kernel:
+          let
+            config = builtins.toJSON {
+              display_name = if (kernel.displayName != "")
+                then kernel.displayName
+                else kernelName;
+              argv = kernel.argv;
+              language = kernel.language;
+            };
+            logo32 =
+              if (kernel.logo32 != null)
+              then "ln -s ${kernel.logo32} 'kernels/${kernelName}/logo-32x32.png';"
+              else "";
+            logo64 =
+              if (kernel.logo64 != null)
+              then "ln -s ${kernel.logo64} 'kernels/${kernelName}/logo-64x64.png';"
+              else "";
+          in ''
+            mkdir 'kernels/${kernelName}';
+            echo '${config}' > 'kernels/${kernelName}/kernel.json';
+            ${logo32}
+            ${logo64}
+          '') kernelDefinitions)}
+
+        mkdir $out
+        cp -r kernels $out
+      '';
+
+    meta = {
+      description = "Wrapper to create jupyter notebook kernel definitions";
+      homepage = http://jupyter.org/;
+      # NIXOS license as this is a nixos meta package.
+      maintainers = with maintainers; [ aborsu ];
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1cfa3463ef3..d0a814623043 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3109,6 +3109,8 @@ with pkgs;
 
   jupp = callPackage ../applications/editors/jupp { };
 
+  jupyterKernels = callPackage ../development/misc/jupyterKernels { };
+
   jwhois = callPackage ../tools/networking/jwhois { };
 
   k2pdfopt = callPackage ../applications/misc/k2pdfopt { };
