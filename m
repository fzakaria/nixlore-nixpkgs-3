From: "Augustin Borsu" <a.borsu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jupyter: init standalone package
Date: Mon, 04 Jun 2018 17:34:34 +0000
Message-ID: <41457.patch.2b5a04edb61a@nixpkgs.nixlore.dev>
In-Reply-To: <41457@nixpkgs.nixlore.dev>
References: <41457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41457/commits/2b5a04edb61a4adb33629da16899f95bf5da284e
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jupyter/default.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/applications/editors/jupyter/default.nix

diff --git a/pkgs/applications/editors/jupyter/default.nix b/pkgs/applications/editors/jupyter/default.nix
new file mode 100644
index 000000000000..c6117d1e4ae1
--- /dev/null
+++ b/pkgs/applications/editors/jupyter/default.nix
@@ -0,0 +1,16 @@
+{ python3
+, jupyterKernels
+, kernelDefinitions ? jupyterKernels.defaultKernelDefinition
+}:
+
+let
+
+  jupyterPath = (jupyterKernels.create  { kernelDefinitions =  kernelDefinitions; });
+
+in
+
+with python3.pkgs; toPythonModule (
+  notebook.overrideAttrs(oldAttrs: {
+    makeWrapperArgs = ["--set JUPYTER_PATH ${jupyterPath}"];
+  })
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0a814623043..6260e744c513 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3109,6 +3109,8 @@ with pkgs;
 
   jupp = callPackage ../applications/editors/jupp { };
 
+  jupyter = callPackage ../applications/editors/jupyter { };
+
   jupyterKernels = callPackage ../development/misc/jupyterKernels { };
 
   jwhois = callPackage ../tools/networking/jwhois { };
