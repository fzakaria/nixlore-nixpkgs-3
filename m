From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Jupyterlab 0.31.12
Date: Sun, 08 Apr 2018 23:07:06 +0000
Message-ID: <38566.c379590201@nixpkgs.nixlore.dev>
In-Reply-To: <38566@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566#issuecomment-379590201
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this on macOS. There was a problem with launching ```jupyter-lab```:
```
[I 18:51:45.038 LabApp] JupyterLab beta preview extension loaded from /nix/store/9wck59c4s6jnf1hiln23mw57qlvd4wj2-python3.6-jupyterlab-0.31.12/lib/python3.6/site-packages/jupyterlab
[I 18:51:45.038 LabApp] JupyterLab application directory is /nix/store/mxrl6zan6h63cwl62bd91bgaghz2d94y-python3-3.6.4/share/jupyter/lab
```
It can not determine application directory correctly and that breaks the web GUI. There is also missing (seemingly optional) dependency on nodejs.

Would you mind applying a following fix:
```diff
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ b/pkgs/development/python-modules/jupyterlab/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, isPy3k, fetchPypi, ipython_genutils, jupyterlab_launcher, notebook }:
+{ lib, buildPythonPackage, isPy3k, fetchPypi, ipython_genutils, jupyterlab_launcher, nodejs, notebook }:
 buildPythonPackage rec {
   pname = "jupyterlab";
   version = "0.31.12";
@@ -12,12 +12,17 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     ipython_genutils
     jupyterlab_launcher
+    nodejs
     notebook
   ];
 
   # Depends on npm
   doCheck = false;
 
+  makeWrapperArgs = [
+    "--set" "JUPYTERLAB_DIR" "$out/share/jupyter/lab"
+  ];
+
   meta = with lib; {
     description = "Jupyter lab environment notebook server extension.";
     license = with licenses; [ bsd3 ];
```
Thank you!
