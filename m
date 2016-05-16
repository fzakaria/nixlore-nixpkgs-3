From: "Eduardo Gomez" <eduardo.gomez@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fake_factory: 0.2 -> 0.5.7
Date: Mon, 16 May 2016 13:21:34 +0000
Message-ID: <15497.patch.3abd1fc37438@nixpkgs.nixlore.dev>
In-Reply-To: <15497@nixpkgs.nixlore.dev>
References: <15497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15497/commits/3abd1fc374386e7ad500a821046b4007f96ba3bb
X-GitHub-Login: edugomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 33 ++++++++++++++----------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae1116ab715c..77c3f772ad61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5902,11 +5902,19 @@ in modules // {
   };
 
   fake_factory = buildPythonPackage rec {
-    name = "fake-factory-0.2";
+    name = "fake-factory-${version}";
+    version = "0.5.7";
+
     src = pkgs.fetchurl {
-      url = mirror://pypi/f/fake-factory/fake-factory-0.2.tar.gz;
-      sha256 = "0qdmk8p4anrj9mf95dh9v7bkhv1pz69hvhlw380kj4iz7b44b6zn";
+      url = "mirror://pypi/f/fake-factory/${name}.tar.gz";
+      sha256 = "1chmarnrdzn4r017n8qlic0m0bbnhw04s3hkwribjvm3mqpb6pa0";
     };
+
+    propagatedBuildInputs = with self; [ six dateutil ipaddress mock ];
+    checkPhase = ''
+      ${python.interpreter} -m unittest faker.tests
+    '';
+
     meta = {
       description = "A Python package that generates fake data for you";
       homepage    = https://pypi.python.org/pypi/fake-factory;
@@ -5916,30 +5924,19 @@ in modules // {
     };
   };
 
-  fake_factory_0_5 = self.fake_factory.override rec {
-    name = "fake-factory-${version}";
-    version = "0.5.7";
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/f/fake-factory/${name}.tar.gz";
-      sha256 = "1chmarnrdzn4r017n8qlic0m0bbnhw04s3hkwribjvm3mqpb6pa0";
-    };
-    propagatedBuildInputs = with self; [ six dateutil ipaddress ];
-
-    # AttributeError: 'module' object has no attribute 'tests'
-    doCheck = false;
-  };
-
   factory_boy = buildPythonPackage rec {
     name = "factory_boy-${version}";
     version = "2.6.1";
+
     src = pkgs.fetchurl {
       url = "mirror://pypi/f/factory_boy/${name}.tar.gz";
       sha256 = "0a21f8kq917fj8xgmyp6gy8vcrlzzgwn80qas0d76h3vjbdy0bdq";
     };
-    propagatedBuildInputs = with self; [ six fake_factory_0_5 mock ];
+
+    propagatedBuildInputs = with self; [ fake_factory ];
 
     meta = {
-      description = "A Python package to create factories for complex object";
+      description = "A Python package to create factories for complex objects";
       homepage    = https://github.com/rbarrois/factory_boy;
       license     = licenses.mit;
     };
