From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] pythonPackages.ipywidgets: refactor add jupyterlab extension
Date: Mon, 05 Nov 2018 22:54:58 +0000
Message-ID: <49807.patch.8fbbd7c5ac0a@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/8fbbd7c5ac0a1f44cade2c08d336e72bc54ae722
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipywidgets/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ipywidgets/default.nix b/pkgs/development/python-modules/ipywidgets/default.nix
index b91b5d7a775b..40cbb164ab48 100644
--- a/pkgs/development/python-modules/ipywidgets/default.nix
+++ b/pkgs/development/python-modules/ipywidgets/default.nix
@@ -24,6 +24,10 @@ buildPythonPackage rec {
   # Tests are not distributed
   # doCheck = false;
 
+  passthru = {
+    jupyterlabExtensions = [ "@jupyter-widgets/jupyterlab-manager" ];
+  };
+
   buildInputs = [ nose pytest mock ];
   propagatedBuildInputs = [
     ipython
@@ -43,4 +47,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fridh ];
   };
-}
\ No newline at end of file
+}
