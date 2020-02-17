From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.ecos-python: init at 2.0.7.post1
Date: Mon, 17 Feb 2020 09:00:54 +0000
Message-ID: <80342.patch.661953c8b111@nixpkgs.nixlore.dev>
In-Reply-To: <80342@nixpkgs.nixlore.dev>
References: <80342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80342/commits/661953c8b11135b79b56bd01915966f551d37d75
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ecos-python/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100755 pkgs/development/python-modules/ecos-python/default.nix

diff --git a/pkgs/development/python-modules/ecos-python/default.nix b/pkgs/development/python-modules/ecos-python/default.nix
new file mode 100755
index 000000000000..69f91172fdfd
--- /dev/null
+++ b/pkgs/development/python-modules/ecos-python/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildPythonPackage, fetchFromGitHub, fetchPypi, nose, numpy, scipy }:
+
+buildPythonPackage rec {
+  pname = "ecos";
+  version = "2.0.7.post1";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "83e90f42b3f32e2a93f255c3cfad2da78dbd859119e93844c45d2fca20bdc758";
+  };
+  
+  # submodule is only part of PyPI tarball, which does not include the test files
+  testSrc = fetchFromGitHub {
+    owner = "embotech";
+    repo = "ecos-python";
+    rev = "2.0.7";
+    sha256 = "0y7rgn3329sx7i82wf567x3cq0jxs27cnif299mj8y4zdglmvfqn";
+  };
+  
+  patchPhase = ''
+    cp ${testSrc}/src/test_interface.py ${testSrc}/src/test_interface_bb.py src
+  '';
+
+  propagatedBuildInputs = [ numpy scipy ];
+  
+  checkInputs = [ nose ];
+  
+  meta = with lib; {
+    description = "Lightweight conic solver for second-order cone programming";
+    homepage = "https://github.com/embotech/ecos";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 148990650dd2..f49babfa8c89 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2553,6 +2553,8 @@ in {
     pythonPackages = self;
   });
 
+  ecos-python = callPackage ../development/python-modules/ecos-python { };
+
   edward = callPackage ../development/python-modules/edward { };
 
   elasticsearch = callPackage ../development/python-modules/elasticsearch { };
