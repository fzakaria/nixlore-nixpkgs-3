From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jupiter: add a kernel jsFile option
Date: Thu, 09 May 2019 06:09:55 +0000
Message-ID: <61177.patch.c4ad72bcb8e8@nixpkgs.nixlore.dev>
In-Reply-To: <61177@nixpkgs.nixlore.dev>
References: <61177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61177/commits/c4ad72bcb8e822bd7fe5aa978f6d35b3b9dae587
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/development/jupyter/kernel-options.nix      | 9 +++++++++
 pkgs/applications/editors/jupyter/kernel.nix             | 8 +++++++-
 pkgs/applications/science/math/sage/default.nix          | 1 +
 3 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/jupyter/kernel-options.nix b/nixos/modules/services/development/jupyter/kernel-options.nix
index 03547637449a..e0f9d2c2555e 100644
--- a/nixos/modules/services/development/jupyter/kernel-options.nix
+++ b/nixos/modules/services/development/jupyter/kernel-options.nix
@@ -40,6 +40,15 @@ with lib;
       '';
     };
 
+    jsFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "{env.sitePackages}/ipykernel/resources/kernel.js";
+      description = ''
+        Path to the kernel's front end javascript file.
+      '';
+    };
+
     logo32 = mkOption {
       type = types.nullOr types.path;
       default = null;
diff --git a/pkgs/applications/editors/jupyter/kernel.nix b/pkgs/applications/editors/jupyter/kernel.nix
index 4a079625d183..23660b54f229 100644
--- a/pkgs/applications/editors/jupyter/kernel.nix
+++ b/pkgs/applications/editors/jupyter/kernel.nix
@@ -15,6 +15,7 @@ let
         "{connection_file}"
       ];
       language = "python";
+      jsFile = null;
       logo32 = "${env.sitePackages}/ipykernel/resources/logo-32x32.png";
       logo64 = "${env.sitePackages}/ipykernel/resources/logo-64x64.png";
     };
@@ -39,13 +40,17 @@ in
 
       ${concatStringsSep "\n" (mapAttrsToList (kernelName: unfilteredKernel:
         let
-          allowedKernelKeys = ["argv" "displayName" "language" "interruptMode" "env" "metadata" "logo32" "logo64"];
+          allowedKernelKeys = ["argv" "displayName" "language" "interruptMode" "env" "metadata" "logo32" "logo64" "jsFile"];
           kernel = filterAttrs (n: v: (any (x: x == n) allowedKernelKeys)) unfilteredKernel;
           config = builtins.toJSON (
             kernel
             // {display_name = if (kernel.displayName != "") then kernel.displayName else kernelName;}
             // (optionalAttrs (kernel ? interruptMode) { interrupt_mode = kernel.interruptMode; })
           );
+          jsFile =
+            if (kernel.jsFile != null)
+            then "ln -s ${kernel.jsFile} 'kernels/${kernelName}/kernel.js';"
+            else "";
           logo32 =
             if (kernel.logo32 != null)
             then "ln -s ${kernel.logo32} 'kernels/${kernelName}/logo-32x32.png';"
@@ -57,6 +62,7 @@ in
         in ''
           mkdir 'kernels/${kernelName}';
           echo '${config}' > 'kernels/${kernelName}/kernel.json';
+          ${jsFile}
           ${logo32}
           ${logo64}
         '') definitions)}
diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
index caf51c3da251..245af5a2f8f5 100644
--- a/pkgs/applications/science/math/sage/default.nix
+++ b/pkgs/applications/science/math/sage/default.nix
@@ -51,6 +51,7 @@ let
       "{connection_file}"
     ];
     language = "sagemath";
+    jsFile = null;
     # just one 16x16 logo is available
     logo32 = "${sage-src}/doc/common/themes/sage/static/sageicon.png";
     logo64 = "${sage-src}/doc/common/themes/sage/static/sageicon.png";
