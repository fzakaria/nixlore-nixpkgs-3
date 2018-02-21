From: "Augustin Borsu" <a.borsu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] jupyterKernel: init no version
Date: Wed, 21 Feb 2018 19:49:37 +0000
Message-ID: <35290.patch.66e2f25d2890@nixpkgs.nixlore.dev>
In-Reply-To: <35290@nixpkgs.nixlore.dev>
References: <35290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35290/commits/66e2f25d2890509d495eb862399e91911414c018
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a meta package for creating a jupyter notebook
kernel definition folder. It must be used in conjunction
with jupyter or jupyterhub to make different environements
availables.
---
 lib/maintainers.nix                           |  1 +
 .../misc/jupyterKernels/default.nix           | 76 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/misc/jupyterKernels/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index afbe5a95508f..8d3913415553 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -12,6 +12,7 @@
   abaldeau = "Andreas Baldeau <andreas@baldeau.net>";
   abbradar = "Nikolay Amiantov <ab@fmap.me>";
   abigailbuccaneer = "Abigail Bunyan <abigailbuccaneer@gmail.com>";
+  aborsu = "Augustin Borsu <a.borsu@gmail.com";
   aboseley = "Adam Boseley <adam.boseley@gmail.com>";
   abuibrahim = "Ruslan Babayev <ruslan@babayev.com>";
   acowley = "Anthony Cowley <acowley@gmail.com>";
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
index f45d74def67e..01e360cfcb09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3009,6 +3009,8 @@ with pkgs;
 
   jupp = callPackage ../applications/editors/jupp { };
 
+  jupyterKernels = callPackage ../development/misc/jupyterKernels { };
+
   jwhois = callPackage ../tools/networking/jwhois { };
 
   k2pdfopt = callPackage ../applications/misc/k2pdfopt { };
