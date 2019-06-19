From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-filter: init at 2.1.0
Date: Wed, 19 Jun 2019 07:06:33 +0000
Message-ID: <63504.patch.32c0fb0cf7ab@nixpkgs.nixlore.dev>
In-Reply-To: <63504@nixpkgs.nixlore.dev>
References: <63504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63504/commits/32c0fb0cf7ab592d083b5b1ffaa9e31d1ada8839
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-filter/default.nix  | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-filter/default.nix

diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
new file mode 100644
index 000000000000..803f3227c0e0
--- /dev/null
+++ b/pkgs/development/python-modules/django-filter/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, fetchPypi
+, django
+, buildPythonPackage
+}:
+buildPythonPackage rec {
+
+  pname = "django-filter";
+  version = "2.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "3dafb7d2810790498895c22a1f31b2375795910680ac9c1432821cbedb1e176d";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [
+    django
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/carltongibson/django-filter/tree/master";
+    license = licenses.bsdOriginal;
+    description = "Django-filter is a reusable Django application for allowing users to filter querysets dynamically.";
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b693d5578cf3..80f71079615e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2547,6 +2547,8 @@ in {
 
   django_extensions = callPackage ../development/python-modules/django-extensions { };
 
+  django-filter = callPackage ../development/python-modules/django-filter { };
+
   django-gravatar2 = callPackage ../development/python-modules/django-gravatar2 { };
 
   django_guardian = callPackage ../development/python-modules/django_guardian { };
