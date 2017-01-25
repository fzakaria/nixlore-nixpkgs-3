From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] pythonPackages.doit: init -> 0.30.0
Date: Wed, 25 Jan 2017 21:58:08 +0000
Message-ID: <22147.patch.9dfa6d542ded@nixpkgs.nixlore.dev>
In-Reply-To: <22147@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147/commits/9dfa6d542ded906305fa6babd622657387c50e4c
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 061dcd68f9b6..97a4290c79c4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6481,6 +6481,28 @@ in {
     };
   };
 
+  doit  = buildPythonPackage (rec {
+    pname = "doit";
+    version= "0.30.0";
+    name = "${pname}-${version}";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/d/${pname}/${name}.tar.gz";
+      sha256 = "0ghj3bsrc5bm30w97bn8nvf5jlabg06xs16g7284mimyr7q9z0j0";
+    };
+
+    propagatedBuildInputs = with self; [ cloudpickle pyinotify pytest ];
+
+    doCheck = false;
+
+    meta = {
+      homepage = "http://pydoit.org";
+      description = "Build make task automation pipeline";
+      license = licenses.mit;
+      maintainers = with maintainers; [ ];
+    };
+  });
+
   dotfiles = buildPythonPackage rec {
     name = "dotfiles-0.6.3";
 
