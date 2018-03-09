From: "Adam Washington" <adam.washington@stfc.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.periodictable: init at 1.5.0
Date: Fri, 09 Mar 2018 12:31:48 +0000
Message-ID: <36636.patch.e1edb55792c6@nixpkgs.nixlore.dev>
In-Reply-To: <36636@nixpkgs.nixlore.dev>
References: <36636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36636/commits/e1edb55792c6c63836402249596becd4469190a0
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a required dependency of SasView, which will be added
in a later commit.
---
 maintainers/maintainer-list.nix    |  5 +++++
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 134ec56788e8..de7b638fe24a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3015,6 +3015,11 @@
     github = "rongcuid";
     name = "Rongcui Dong";
   };
+  rprospero = {
+    email = "rprospero+nix@gmail.com";
+    github = "rprospero";
+    name = "Adam Washington";
+  };
   rszibele = {
     email = "richard@szibele.com";
     github = "rszibele";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76fbeb202dc1..cc525cb1c9f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12276,6 +12276,26 @@ in {
     };
   };
 
+  periodictable = buildPythonPackage rec{
+    name = "${pname}-${version}";
+    pname = "periodictable";
+    version = "1.5.0";
+
+    propagatedBuildInputs = with self; [numpy pyparsing];
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "1cjk6aqcz41nxm4fpriz01vqdafd6g57cjk0wh1iklk5cx6c085h";
+    };
+
+    meta = {
+      homepage = http://www.reflectometry.org/danse/software.html;
+      description = "an extensible periodic table of the elements prepopulated with data important to neutron and x-ray scattering experiments";
+      license = licenses.publicDomain;
+      maintainers = with maintainers; [ rprospero ];
+    };
+  };
+
   pg8000 = buildPythonPackage rec {
     name = "pg8000-1.10.1";
 
