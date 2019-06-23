From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] pythonPackages.django-tables2: init at 2.0.6
Date: Sun, 23 Jun 2019 15:42:50 +0000
Message-ID: <63692.patch.9d215aa62df1@nixpkgs.nixlore.dev>
In-Reply-To: <63692@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692/commits/9d215aa62df13e3f3ec4a90a5da3deca26a42073
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-tables2/default.nix | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-tables2/default.nix

diff --git a/pkgs/development/python-modules/django-tables2/default.nix b/pkgs/development/python-modules/django-tables2/default.nix
new file mode 100644
index 000000000000..a5fb9c9d815d
--- /dev/null
+++ b/pkgs/development/python-modules/django-tables2/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildPythonPackage, fetchPypi, django }:
+
+buildPythonPackage rec {
+  pname = "django-tables2";
+  version = "2.0.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1bm022gbm3l4ngamjb6icg25047js64yar3mpdwpn59sc038c0wq";
+  };
+
+  propagatedBuildInputs = [ django ];
+
+  # test files not included in package
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "An app for creating HTML tables";
+    homepage = "https://django-tables2.readthedocs.io/en/latest/";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ gerschtli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df0da2c23bcc..f8e23f621e7b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2979,6 +2979,8 @@ in {
 
   django_silk = callPackage ../development/python-modules/django_silk { };
 
+  django-tables2 = callPackage ../development/python-modules/django-tables2 { };
+
   django_taggit = callPackage ../development/python-modules/django_taggit { };
 
   django_treebeard = callPackage ../development/python-modules/django_treebeard { };
