From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pythonPackages.django-filter: init at 2.1.0
Date: Thu, 20 Jun 2019 00:17:53 +0000
Message-ID: <63545.patch.e2c79ad7ccb1@nixpkgs.nixlore.dev>
In-Reply-To: <63545@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545/commits/e2c79ad7ccb1490172b24af53e5f2749f86c49ea
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-filter/default.nix  | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-filter/default.nix

diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
new file mode 100644
index 000000000000..c627c636bb43
--- /dev/null
+++ b/pkgs/development/python-modules/django-filter/default.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, fetchPypi, fetchpatch
+, buildPythonPackage, pythonOlder
+, django, python, django-crispy-forms, mock, djangorestframework
+}:
+buildPythonPackage rec {
+
+  pname = "django-filter";
+  version = "2.1.0";
+
+  disabled = pythonOlder "3.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "3dafb7d2810790498895c22a1f31b2375795910680ac9c1432821cbedb1e176d";
+  };
+
+  # Big thanks to `risicle` for helping out with this patch!
+  patches = [ (fetchpatch {
+    name = "fix-dst-test.patch";
+    url = https://github.com/carltongibson/django-filter/pull/1058/commits/9c0b06610dbd5b69a006ae121d383ef49cc70fff.patch;
+    sha256 = "0rrbqxjcwwkcldxi1q38cf2wcl9rgk7yyyc6rxwswi45r9sxihgb";
+  }) ];
+
+  propagatedBuildInputs = [ django ];
+  
+  checkInputs = [
+    djangorestframework
+    mock
+    django-crispy-forms
+  ];
+
+  checkPhase = "${python.interpreter} runtests.py";
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/carltongibson/django-filter/tree/master";
+    license = licenses.bsdOriginal;
+    description = "Django-filter is a reusable Django application for allowing users to filter querysets dynamically.";
+    maintainers = with maintainers; [ BadDecisionsAlex ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86311fd78f36..639f02d33a6b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2555,6 +2555,8 @@ in {
 
   django_extensions = callPackage ../development/python-modules/django-extensions { };
 
+  django-filter = callPackage ../development/python-modules/django-filter { };
+
   django-gravatar2 = callPackage ../development/python-modules/django-gravatar2 { };
 
   django_guardian = callPackage ../development/python-modules/django_guardian { };
