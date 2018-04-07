From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jupyterlab: fix JUPYTERLAB_DIR lookup
Date: Sat, 07 Apr 2018 18:08:57 +0000
Message-ID: <38566.patch.48bc430dea3a@nixpkgs.nixlore.dev>
In-Reply-To: <38566@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566/commits/48bc430dea3a5ad7c89edb28d4aa19fe25a78124
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without this option jupyterlab will look into the system python installation directories
---
 pkgs/development/python-modules/jupyterlab/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
index 6e942a6286fa..4cf69a1114e7 100644
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ b/pkgs/development/python-modules/jupyterlab/default.nix
@@ -15,6 +15,10 @@ buildPythonPackage rec {
     notebook
   ];
 
+  makeWrapperArgs = [
+    "--set" "JUPYTERLAB_DIR" "$out/share/jupyter/lab"
+  ];
+
   # Depends on npm
   doCheck = false;
 
