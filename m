From: "Peter Romfeld" <peter.romfeld.hk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django-debug-toolbar: init at 1.11
Date: Fri, 01 Feb 2019 05:06:47 +0000
Message-ID: <55033.patch.1d11dfb85bc3@nixpkgs.nixlore.dev>
In-Reply-To: <55033@nixpkgs.nixlore.dev>
References: <55033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55033/commits/1d11dfb85bc31319f5d8745beeaf5808749dab03
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-debug-toolbar/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-debug-toolbar/default.nix

diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
new file mode 100644
index 000000000000..aeaab2272660
--- /dev/null
+++ b/pkgs/development/python-modules/django-debug-toolbar/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, buildPythonPackage, fetchPypi
+, django, sqlparse }:
+
+buildPythonPackage rec {
+  pname = "django-debug-toolbar";
+  version = "1.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0dipzh82lh3qs9igbb37dhw763mzbxz9g3b84kxn7csxqrh5pmw9";
+  };
+
+  # django.core.exceptions.ImproperlyConfigured (path issue with DJANGO_SETTINGS_MODULE?)
+  doCheck = false;
+
+  propagatedBuildInputs = [ django sqlparse ];
+
+  meta = with lib; {
+    description = "Configurable set of panels that display various debug information";
+    homepage = https://github.com/jazzband/django-debug-toolbar;
+    maintainers = with maintainers; [ peterromfeldhk ];
+    # license = with licenses; [ ??? ]; # not sure what license that is
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41fc79cc9f2f..162a46daee56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2254,6 +2254,8 @@ in {
 
   django-cors-headers = callPackage ../development/python-modules/django-cors-headers { };
 
+  django-debug-toolbar = callPackage ../development/python-modules/django-debug-toolbar { };
+
   django-discover-runner = callPackage ../development/python-modules/django-discover-runner { };
 
   django_environ = callPackage ../development/python-modules/django_environ { };
