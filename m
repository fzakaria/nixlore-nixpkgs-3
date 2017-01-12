From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] py2app: init at 0.10
Date: Thu, 12 Jan 2017 08:29:09 +0000
Message-ID: <21829.patch.96181e65821e@nixpkgs.nixlore.dev>
In-Reply-To: <21829@nixpkgs.nixlore.dev>
References: <21829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21829/commits/96181e65821e187450a216bb4f72c426e4885cf1
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe646cdb34de..62fb2dd3f0c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19427,6 +19427,27 @@ in {
   };
 
 
+  py2app = buildPythonPackage rec {
+    name = "py2app-0.10";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/py2app/${name}.tar.gz";
+      sha256 = "0pmaxrvx2vnlgsdlbzqr32v2j0n81n07x4xrc2nigfdnrxsxvcc2";
+    };
+
+    doCheck = false;
+
+    propagatedBuildInputs = with self; [ altgraph macholib modulegraph ];
+
+    meta = {
+      description = "Create standalone Mac OS X applications with Python";
+      homepage = "https://pythonhosted.org/py2app/";
+      license = licenses.mit;
+      platforms = platforms.darwin;
+    };
+  };
+
+
   pyacoustid = buildPythonPackage rec {
     name = "pyacoustid-1.1.0";
 
