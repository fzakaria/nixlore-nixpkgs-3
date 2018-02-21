From: "Augustin Borsu" <a.borsu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] jupyter: init standalone package
Date: Wed, 21 Feb 2018 19:49:38 +0000
Message-ID: <35290.patch.f8ae3a83e5eb@nixpkgs.nixlore.dev>
In-Reply-To: <35290@nixpkgs.nixlore.dev>
References: <35290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35290/commits/f8ae3a83e5eb78033dbbeb131079ca07adda58cc
X-GitHub-Login: schneefux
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
index 01e360cfcb09..c373accd0e67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3009,6 +3009,8 @@ with pkgs;
 
   jupp = callPackage ../applications/editors/jupp { };
 
+  jupyter = callPackage ../applications/editors/jupyter { };
+
   jupyterKernels = callPackage ../development/misc/jupyterKernels { };
 
   jwhois = callPackage ../tools/networking/jwhois { };
