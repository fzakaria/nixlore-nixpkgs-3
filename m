From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.jupyterlab: 0.4.1 -> 0.31.12
Date: Wed, 11 Apr 2018 05:44:45 +0000
Message-ID: <38724.patch.376c0be8ece1@nixpkgs.nixlore.dev>
In-Reply-To: <38724@nixpkgs.nixlore.dev>
References: <38724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38724/commits/376c0be8ece1cb03cadcd92b0b58f0f6e599ea56
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ea7fd43374e..cbc6317220dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5189,16 +5189,15 @@ in {
 
   jupyterlab = buildPythonPackage rec {
     name = "jupyterlab-${version}";
-    version = "0.4.1";
+    version = "0.31.12";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/j/jupyterlab/${name}.tar.gz";
-      sha256 = "91dc4d7dfb1e6ab97e28d6e3a2fc38f5f65d368201c00fd0ed077519258e67bb";
+      sha256 = "1hp6p9bsr863glildgs2iy1a4l99m7rxj2sy9fmkxp5zhyhqvsrz";
     };
 
-    propagatedBuildInputs = with self; [ notebook ];
+    propagatedBuildInputs = with self; [ notebook jupyterlab_launcher ];
 
-    # No tests in archive
     doCheck = false;
 
     meta = {
