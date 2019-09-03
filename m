From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django-extensions: 2.1.9 -> 2.2.1
Date: Tue, 03 Sep 2019 12:07:50 +0000
Message-ID: <68004.patch.85b1fe334e00@nixpkgs.nixlore.dev>
In-Reply-To: <68004@nixpkgs.nixlore.dev>
References: <68004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68004/commits/85b1fe334e00f4d8d9cc939c54a88017aed71352
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-extensions/default.nix             | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
index 1e9a6ac764d3..69e984167e72 100644
--- a/pkgs/development/python-modules/django-extensions/default.nix
+++ b/pkgs/development/python-modules/django-extensions/default.nix
@@ -3,33 +3,38 @@
 , django, shortuuid, python-dateutil, pytest
 , pytest-django, pytestcov, mock, vobject
 , werkzeug, glibcLocales, factory_boy
+, fetchpatch
 }:
 
 buildPythonPackage rec {
   pname = "django-extensions";
-  version = "2.1.9";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "08vggm6wrn5cbf8brfprif0rjrkqz06wddsw0ir1skkk8q2sp1b2";
+    sha256 = "1g7lg0iwmzfdb747fkfgcy890axpfyzv3606axhyd6cvkbg2mz4d";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/${pname}/${pname}/commit/e30b30c9a5c688b41e39b0e1e9dba1e5f0589adf.patch";
+      sha256 = "1dfpadqcdyq62pwws5dvhy0zb3r3b8flznhqni85l0vbk0cki0dd";
+    })
+  ];
   postPatch = ''
     substituteInPlace setup.py --replace "'tox'," ""
 
-    # not yet pytest 5 compatible?
-    rm tests/management/commands/test_set_fake_emails.py
-    rm tests/management/commands/test_set_fake_passwords.py
-    rm tests/management/commands/test_validate_templates.py
-
     # pip should not be used during tests...
     rm tests/management/commands/test_pipchecker.py
   '';
 
   propagatedBuildInputs = [ six ] ++ lib.optional (pythonOlder "3.5") typing;
 
+  # Some of the tests use localhost networking.
+  __darwinAllowLocalNetworking = true;
+
   checkInputs = [
     django shortuuid python-dateutil pytest
     pytest-django pytestcov mock vobject
