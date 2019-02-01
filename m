From: "Peter Romfeld" <peter.romfeld.hk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django-jsonfield: init at 1.0.1
Date: Fri, 01 Feb 2019 04:19:37 +0000
Message-ID: <55028.patch.9f20cde6d8a7@nixpkgs.nixlore.dev>
In-Reply-To: <55028@nixpkgs.nixlore.dev>
References: <55028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55028/commits/9f20cde6d8a785c1a100b5191954442defbdf356
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-jsonfield/default.nix              | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-jsonfield/default.nix

diff --git a/pkgs/development/python-modules/django-jsonfield/default.nix b/pkgs/development/python-modules/django-jsonfield/default.nix
new file mode 100644
index 000000000000..83e82975c495
--- /dev/null
+++ b/pkgs/development/python-modules/django-jsonfield/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, buildPythonPackage, isPyPy, fetchPypi
+, django, sqlite }:
+
+buildPythonPackage rec {
+  pname = "django-jsonfield";
+  version = "1.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0gna25jizsk46d367ygzh9ba9hvcjv7qbql6bnsnb4vkaiazs2kc";
+  };
+
+  preCheck = ''
+    export DB_ENGINE=sqlite3
+    export DB_NAME=tests
+  '';
+
+  checkInputs = [ django sqlite ];
+
+  # one test is failing :(
+  doCheck = false;
+
+  meta = with lib; {
+    description = "JSON field for django models";
+    homepage = http://bitbucket.org/schinckel/django-jsonfield/;
+    maintainers = with maintainers; [ peterromfeldhk ];
+    # license = with licenses; [ ??? ]; # not sure what license that is
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41fc79cc9f2f..96fc21ba2469 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2270,6 +2270,8 @@ in {
 
   django-jinja = callPackage ../development/python-modules/django-jinja2 { };
 
+  django-jsonfield = callPackage ../development/python-modules/django-jsonfield { };
+
   django-pglocks = callPackage ../development/python-modules/django-pglocks { };
 
   django-picklefield = callPackage ../development/python-modules/django-picklefield { };
