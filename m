From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.django_hijack_admin: init at 2.1.5
Date: Fri, 08 Dec 2017 11:33:45 +0000
Message-ID: <32447.patch.13d46963fced@nixpkgs.nixlore.dev>
In-Reply-To: <32447@nixpkgs.nixlore.dev>
References: <32447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32447/commits/13d46963fced17b4b583befaf34f326143456947
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-hijack-admin/default.nix           | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-hijack-admin/default.nix

diff --git a/pkgs/development/python-modules/django-hijack-admin/default.nix b/pkgs/development/python-modules/django-hijack-admin/default.nix
new file mode 100644
index 000000000000..b2d28229d94b
--- /dev/null
+++ b/pkgs/development/python-modules/django-hijack-admin/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, buildPythonPackage, fetchFromGitHub, python,
+  django_hijack, django_nose }:
+buildPythonPackage rec {
+  pname = "django-hijack-admin";
+  version = "2.1.5";
+  name = "${pname}-${version}";
+
+  # the pypi packages don't include everything required for the tests
+  src = fetchFromGitHub {
+    owner = "arteria";
+    repo = "django-hijack-admin";
+    rev = "v${version}";
+    sha256 = "02j75blvkjiz5mv5wc4jxl27rgmjsrl6l67a3p8342jwazzsm6jg";
+  };
+
+  checkInputs = [ django_nose ];
+  propagatedBuildInputs = [ django_hijack ];
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} runtests.py hijack_admin
+    runHook postCheck
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Admin integration for django-hijack";
+    homepage = https://github.com/arteria/django-hijack;
+    license = licenses.mit;
+    maintainers = with maintainers; [ lsix ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2967ebf61877..9e5139983342 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7803,6 +7803,8 @@ in {
   # See the Nixpkgs manual for examples on how to override the package set.
   django_hijack = callPackage ../development/python-modules/django-hijack { };
 
+  django_hijack_admin = callPackage ../development/python-modules/django-hijack-admin { };
+
   django_nose = buildPythonPackage rec {
     name = "django-nose-${version}";
     version = "1.4.4";
