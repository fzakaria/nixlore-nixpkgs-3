From: "Jaanus Torp" <jaanus@saun.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lambda0builders: init at 0.0.5
Date: Mon, 31 Dec 2018 00:04:05 +0000
Message-ID: <53097.patch.9cf54ae67089@nixpkgs.nixlore.dev>
In-Reply-To: <53097@nixpkgs.nixlore.dev>
References: <53097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53097/commits/9cf54ae6708910d2038e3fbe60a467e75d9623a6
X-GitHub-Login: jnsaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../aws-lambda-builders/default.nix           | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/aws-lambda-builders/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 48474b21235d..7985916f9e35 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2087,6 +2087,11 @@
     github = "jmettes";
     name = "Jonathan Mettes";
   };
+  jnsaff = {
+    email = "jaanus@saun.ee";
+    github = "jnsaff";
+    name = "Jaanus Torp";
+  };
   Jo = {
     email = "0x4A6F@shackspace.de";
     name = "Joachim Ernst";
diff --git a/pkgs/development/python-modules/aws-lambda-builders/default.nix b/pkgs/development/python-modules/aws-lambda-builders/default.nix
new file mode 100644
index 000000000000..88f3c00ae2be
--- /dev/null
+++ b/pkgs/development/python-modules/aws-lambda-builders/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, six
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "aws-lambda-builders";
+  version = "0.0.5";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "aws_lambda_builders";
+    sha256 = "4380dd8430f443b46867ff2b03c9673ed6042a3ffc6f05c18764d062d04c4049";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    six
+    setuptools
+    wheel
+  ];
+
+  meta = with lib; {
+    description = "Python library to compile, build & package AWS Lambda functions for several runtimes & frameworks.";
+    homepage = https://github.com/awslabs/aws-lambda-builders;
+    license = lib.licenses.asl20;
+    maintainers = with maintainers; [ jnsaff ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec86a570c7cb..304c793f07d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -220,6 +220,8 @@ in {
 
   aws-adfs = callPackage ../development/python-modules/aws-adfs { };
 
+  aws-lambda-builders = callPackage ../development/python-modules/aws-lambda-builders { };
+
   atomman = callPackage ../development/python-modules/atomman { };
 
   # packages defined elsewhere
