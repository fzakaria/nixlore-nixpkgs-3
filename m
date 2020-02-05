From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pytest-memprof: init at 0.2.0
Date: Wed, 05 Feb 2020 14:54:43 +0000
Message-ID: <79276.patch.25d38fd2bd79@nixpkgs.nixlore.dev>
In-Reply-To: <79276@nixpkgs.nixlore.dev>
References: <79276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79276/commits/25d38fd2bd795bfe04d2fd09ced1c7d8b8446c12
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-memprof/default.nix | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-memprof/default.nix

diff --git a/pkgs/development/python-modules/pytest-memprof/default.nix b/pkgs/development/python-modules/pytest-memprof/default.nix
new file mode 100644
index 000000000000..caad9d6ee2c3
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-memprof/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildPythonPackage, fetchFromGitLab, psutil, pytest }:
+
+buildPythonPackage rec {
+  pname = "pytest-memprof";
+  version = "0.2.0";
+  
+  src = fetchFromGitLab {
+    owner = "uweschmitt";
+    repo = "pytest-memprof";
+    # version 0.2.0 is not released on Gitlab
+    rev = "5629cdfc0a0dd4667543c2b475630e51db616575";
+    sha256 = "0gakn76apri95aa2n1krj1qp0i8mbzgmkaic09hxj3x2faj5i8n1";
+  };
+   
+  propagatedBuildInputs = [ psutil ];
+
+  checkInputs = [ pytest ];
+  
+  checkPhase = ''
+    pytest tests
+  '';
+  
+  meta = with lib; {
+    description = "Estimates memory consumption of test functions";
+    homepage = "https://gitlab.com/uweschmitt/pytest-memprof";
+    license = licenses.bsdOriginal;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 148990650dd2..5763a2f6fb36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1222,6 +1222,8 @@ in {
 
   pytest-flask = callPackage ../development/python-modules/pytest-flask { };
 
+  pytest-memprof = callPackage ../development/python-modules/pytest-memprof { };
+
   pytest-mypy = callPackage ../development/python-modules/pytest-mypy { };
 
   pytest-ordering = callPackage ../development/python-modules/pytest-ordering { };
