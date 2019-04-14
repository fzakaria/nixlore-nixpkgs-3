From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cvxpy: init at 1.0.21
Date: Sun, 14 Apr 2019 20:23:40 +0000
Message-ID: <59518.patch.53c109ceaf8a@nixpkgs.nixlore.dev>
In-Reply-To: <59518@nixpkgs.nixlore.dev>
References: <59518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59518/commits/53c109ceaf8a68b0e8b5ac70fd0f95a5e8a4d090
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cvxpy/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/cvxpy/default.nix

diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
new file mode 100644
index 000000000000..119905dbe512
--- /dev/null
+++ b/pkgs/development/python-modules/cvxpy/default.nix
@@ -0,0 +1,40 @@
+{ buildPythonPackage
+, fetchPypi
+, osqp
+, ecos
+, scs
+, multiprocess
+, fastcache
+, six
+, numpy
+, scipy
+, nose
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "cvxpy";
+  version = "1.0.21";
+
+  propagatedBuildInputs = [
+    osqp ecos scs multiprocess fastcache six numpy scipy
+  ];
+
+  checkInputs = [ nose ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "11hdrgdcb7idncrbr00rmrxhi7f8sjm134x4wgqkkxwppklk36xv";
+  };
+
+  # Tests not discovered correctly on python3 unless nosetests invoked
+  # explicitly.
+  checkPhase = "nosetests -v";
+
+  meta = {
+    description = "A Python-embedded modeling language for convex optimization problems";
+    homepage = https://www.cvxpy.org;
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.teh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 441241c1be6e..574532d8db57 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -489,6 +489,8 @@ in {
 
   curio = callPackage ../development/python-modules/curio { };
 
+  cvxpy = callPackage ../development/python-modules/cvxpy { };
+
   dendropy = callPackage ../development/python-modules/dendropy { };
 
   dependency-injector = callPackage ../development/python-modules/dependency-injector { };
