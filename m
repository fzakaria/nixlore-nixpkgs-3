From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.hsjon: init at 3.0.0
Date: Mon, 18 Sep 2017 09:12:28 +0000
Message-ID: <29524.patch.ca7c3ecb438f@nixpkgs.nixlore.dev>
In-Reply-To: <29524@nixpkgs.nixlore.dev>
References: <29524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29524/commits/ca7c3ecb438fba8eea634e2a8c9668823981520f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 43c4815d043c..94312b6d40ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -181,6 +181,27 @@ in {
     hdf5 = pkgs.hdf5-mpi;
   };
 
+  hjson = buildPythonPackage rec {
+    name = "hjson-${version}";
+    version = "3.0.0";
+    disabled = pythonOlder "2.6";
+
+    src = fetchurl {
+      url = "mirror://pypi/h/hjson/${name}.tar.gz";
+      sha256 = "1mwxz70387x08risv1aq3cqdqzbyfcayp5x40ppi6z5pj9ib7y4w";
+    };
+
+    buildInputs = with pkgs.pythonPackages; [ simplejson ];
+
+    doCheck = false;
+
+    meta = {
+      homepage = http://github.com/hjson/hjson-py;
+      description = "a user interface for JSON";
+      license = licenses.MIT;
+    };
+  };
+
   intelhex = callPackage ../development/python-modules/intelhex { };
 
   mpi4py = callPackage ../development/python-modules/mpi4py {
