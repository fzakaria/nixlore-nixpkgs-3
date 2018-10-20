From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python3.pkgs.social-auth-app-django: init at 2.1.0
Date: Sat, 20 Oct 2018 00:10:54 +0000
Message-ID: <48726.patch.5801974a7133@nixpkgs.nixlore.dev>
In-Reply-To: <48726@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726/commits/5801974a71338f1b7c0a9177614f60cc9f8249d9
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../social-auth-app-django/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/social-auth-app-django/default.nix

diff --git a/pkgs/development/python-modules/social-auth-app-django/default.nix b/pkgs/development/python-modules/social-auth-app-django/default.nix
new file mode 100644
index 000000000000..96d82d1ab404
--- /dev/null
+++ b/pkgs/development/python-modules/social-auth-app-django/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, python
+, six
+, social-auth-core
+, mock
+, django
+}:
+
+buildPythonPackage rec {
+  pname = "social-auth-app-django";
+  version = "2.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1shdzc5rwmi8vl4wf28iw1jmbdfd36r5r26xglszy4dxizpqphmp";
+  };
+
+  propagatedBuildInputs = [
+    six
+    social-auth-core
+  ];
+
+  checkInputs = [
+    mock
+    django
+  ];
+
+  checkPhase = ''
+    mkdir tests/templates
+    echo -n test > tests/templates/test.html
+    ${python.interpreter} manage.py test
+  '';
+
+  meta = with lib; {
+    description = "Python Social Authentication, Django integration";
+    homepage = https://github.com/python-social-auth/social-app-django;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 761f872bc5d6..03e498a5ef5e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4376,6 +4376,8 @@ in {
 
   smartdc = callPackage ../development/python-modules/smartdc { };
 
+  social-auth-app-django = callPackage ../development/python-modules/social-auth-app-django { };
+
   social-auth-core = callPackage ../development/python-modules/social-auth-core {
     inherit (pkgs) xmlsec;
   };
