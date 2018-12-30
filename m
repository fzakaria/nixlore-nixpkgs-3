From: "Jaanus Torp" <jaanus@saun.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] serverlessrepo: init at 0.1.6
Date: Sun, 30 Dec 2018 23:47:46 +0000
Message-ID: <53095.patch.6707b7df700b@nixpkgs.nixlore.dev>
In-Reply-To: <53095@nixpkgs.nixlore.dev>
References: <53095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53095/commits/6707b7df700b621531c07b25ff900583218263d2
X-GitHub-Login: jnsaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../python-modules/serverlessrepo/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/serverlessrepo/default.nix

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
diff --git a/pkgs/development/python-modules/serverlessrepo/default.nix b/pkgs/development/python-modules/serverlessrepo/default.nix
new file mode 100644
index 000000000000..be27a6d6d437
--- /dev/null
+++ b/pkgs/development/python-modules/serverlessrepo/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyyaml
+, boto3
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "serverlessrepo";
+  version = "0.1.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "384dc37394ffe1c8036f79a78b15bada4cb954a39f07bdf68f123c1a191fd0b2";
+  };
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    pyyaml
+    boto3
+    six
+  ];
+
+  meta = with lib; {
+    description = "A Python library with convenience helpers for working with the AWS Serverless Application Repository.";
+    homepage = https://github.com/awslabs/aws-serverlessrepo-python;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jnsaff ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec86a570c7cb..fb95f5ab9a15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -220,6 +220,8 @@ in {
 
   aws-adfs = callPackage ../development/python-modules/aws-adfs { };
 
+  serverlessrepo = callPackage ../development/python-modules/serverlessrepo { };
+
   atomman = callPackage ../development/python-modules/atomman { };
 
   # packages defined elsewhere
