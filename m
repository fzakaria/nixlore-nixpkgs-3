From: "Peter Romfeld" <peter.romfeld.hk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django-sql-explorer: init at 1.1.2
Date: Fri, 01 Feb 2019 04:32:06 +0000
Message-ID: <55029.patch.20eff883b197@nixpkgs.nixlore.dev>
In-Reply-To: <55029@nixpkgs.nixlore.dev>
References: <55029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55029/commits/20eff883b197b9cd2549d750233af4edd8e72055
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-sql-explorer/default.nix           | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-sql-explorer/default.nix

diff --git a/pkgs/development/python-modules/django-sql-explorer/default.nix b/pkgs/development/python-modules/django-sql-explorer/default.nix
new file mode 100644
index 000000000000..3beb80ea28cd
--- /dev/null
+++ b/pkgs/development/python-modules/django-sql-explorer/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, buildPythonPackage, isPyPy, fetchPypi
+, six, django, sqlparse, unicodecsv }:
+
+buildPythonPackage rec {
+  pname = "django-sql-explorer";
+  version = "1.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1kpaz4ch3m4i9jmqwkjcinjlqypqab02sh97vvig8dqhlmrbkrv5";
+  };
+
+  propagatedBuildInputs = [ six django sqlparse unicodecsv ];
+
+  # django.core.exceptions.ImproperlyConfigured (path issue with DJANGO_SETTINGS_MODULE?)
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Quickly write and share SQL queries in a simple, usable SQL editor";
+    homepage = https://github.com/groveco/django-sql-explorer;
+    maintainers = with maintainers; [ peterromfeldhk ];
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41fc79cc9f2f..0304cee67200 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2282,6 +2282,8 @@ in {
 
   django-sites = callPackage ../development/python-modules/django-sites { };
 
+  django-sql-explorer = callPackage ../development/python-modules/django-sql-explorer { };
+
   django-sr = callPackage ../development/python-modules/django-sr { };
 
   django_tagging = callPackage ../development/python-modules/django_tagging { };
