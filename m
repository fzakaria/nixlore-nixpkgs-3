From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] python3.pkgs.django-crispy-forms: init at 1.7.2
Date: Sat, 20 Oct 2018 00:10:55 +0000
Message-ID: <48726.patch.67bbcc6ec840@nixpkgs.nixlore.dev>
In-Reply-To: <48726@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726/commits/67bbcc6ec840351888095ac57aa148b6c5e6335b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-crispy-forms/default.nix           | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-crispy-forms/default.nix

diff --git a/pkgs/development/python-modules/django-crispy-forms/default.nix b/pkgs/development/python-modules/django-crispy-forms/default.nix
new file mode 100644
index 000000000000..9e21510c8ac9
--- /dev/null
+++ b/pkgs/development/python-modules/django-crispy-forms/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, buildPythonPackage, fetchPypi, pytest-django, pytest }:
+
+buildPythonPackage rec {
+  pname = "django-crispy-forms";
+  version = "1.7.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0pv7y648i8iz7mf64gkjizpbx5d01ap2s4vqqa30n38if6wvlljr";
+  };
+
+  checkInputs = [
+    pytest pytest-django
+  ];
+
+  # see Makefile
+  checkPhase = ''
+    DJANGO_SETTINGS_MODULE=crispy_forms.tests.test_settings py.test crispy_forms/tests
+  '';
+
+  # ???: Tests are trying to access the build directory using the sandbox-external path
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Web APIs for Django, made easy";
+    homepage = http://www.django-rest-framework.org/;
+    maintainers = with maintainers; [ desiderius ];
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03e498a5ef5e..f883f6f22f96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2248,6 +2248,8 @@ in {
 
   django-cors-headers = callPackage ../development/python-modules/django-cors-headers { };
 
+  django-crispy-forms = callPackage ../development/python-modules/django-crispy-forms { };
+
   django-discover-runner = callPackage ../development/python-modules/django-discover-runner { };
 
   django_environ = callPackage ../development/python-modules/django_environ { };
