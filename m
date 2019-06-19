From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.google-appengine: init at 1.5.1
Date: Wed, 19 Jun 2019 21:31:27 +0000
Message-ID: <63538.patch.24f1e199c485@nixpkgs.nixlore.dev>
In-Reply-To: <63538@nixpkgs.nixlore.dev>
References: <63538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63538/commits/24f1e199c485b167cf4b2cc8dffdec565eee2838
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-appengine/default.nix              | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-appengine/default.nix

diff --git a/pkgs/development/python-modules/google-appengine/default.nix b/pkgs/development/python-modules/google-appengine/default.nix
new file mode 100644
index 000000000000..aec1a7557863
--- /dev/null
+++ b/pkgs/development/python-modules/google-appengine/default.nix
@@ -0,0 +1,29 @@
+{ stdenv
+, fetchPypi
+, buildPythonPackage
+, ez_setup, setuptools
+}:
+buildPythonPackage rec {
+
+  pname = "google-appengine";
+  version = "1.5.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "d4e8205d0e00036b36db67e2ade44f155aa31eaba0f8fefdccccb528bfbc0b00";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [
+    ez_setup
+    setuptools
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "http://pypi.org/project/google-appengine";
+    license = licenses.bsdOriginal;
+    description = "Google's AppEngine SDK to be run outside of virtualenv.";
+    maintainer = with maintainers; [ BadDecisionsAlex ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e05558349441..14a4bc961682 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2897,6 +2897,8 @@ in {
       };
     });
 
+  google-appengine = callPackage ../development/python-modules/google-appengine { };
+
   google_apputils = callPackage ../development/python-modules/google_apputils { };
 
   google_auth = callPackage ../development/python-modules/google_auth { };
