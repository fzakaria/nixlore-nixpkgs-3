From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] pythonPackages.nbconvert: fix missing dependency
Date: Sat, 23 Apr 2016 14:51:34 +0000
Message-ID: <14927.patch.337e4f35744e@nixpkgs.nixlore.dev>
In-Reply-To: <14927@nixpkgs.nixlore.dev>
References: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927/commits/337e4f35744e612d363b02ffbdf5da7ecbcbb865
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22e63ed96183..745603a3892c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12484,9 +12484,11 @@ in modules // {
 
   nbconvert = buildPythonPackage rec {
     name = "nbconvert";
-    buildInputs = with self; [nose ipykernel ];
+    version = "4.1.0";
+    # Newer version require Flit package `entrypoints`
 
-    propagatedBuildInputs = with self; [mistune jinja2 pygments traitlets jupyter_core nbformat ipykernel tornado jupyter_client];
+    buildInputs = with self; [nose ipykernel ];
+    propagatedBuildInputs = with self; [ mistune jinja2 pygments traitlets jupyter_core nbformat ipykernel tornado jupyter_client];
 
     checkPhase = ''
       nosetests -v
