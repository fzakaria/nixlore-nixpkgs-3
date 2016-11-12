From: "Adam Beckmeyer" <adam_git@thebeckmeyers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: pint: init at 0.7.2
Date: Sat, 12 Nov 2016 19:53:58 +0000
Message-ID: <20370.patch.3d42d8bb8ad7@nixpkgs.nixlore.dev>
In-Reply-To: <20370@nixpkgs.nixlore.dev>
References: <20370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20370/commits/3d42d8bb8ad7ceb59b7206ecaa37be17dfc5610d
X-GitHub-Login: non-Jedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59dfde790ae0..d3e9e0af0d6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14909,6 +14909,20 @@ in {
     };
   };
 
+  pint = buildPythonPackage rec {
+    name = "pint-${version}";
+    version = "0.7.2";
+
+    meta = {
+      description = "Physical quantities module";
+      license = licenses.bsd3;
+    };
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/c5/e5/1c317a30e51810d6ac1d744a6c232569c5a06d4478bdd20c2f0614d117e7/Pint-0.7.2.tar.gz";
+      sha256 = "1bbp5s34gcb9il2wyz4spznshahwbjvwi5bhjm7bnxk358spvf9q";
+    };
+  };
 
   plover = buildPythonPackage rec {
     name = "plover-${version}";
