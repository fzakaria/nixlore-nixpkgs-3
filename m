From: "Ashley Gillman" <gillmanash@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] pythonPackages.nibabel: Move to separate file.
Date: Tue, 16 Jan 2018 03:34:18 +0000
Message-ID: <33916.patch.265e9be36ad6@nixpkgs.nixlore.dev>
In-Reply-To: <33916@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916/commits/265e9be36ad628a8a528011790a1fe00b2edfccb
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nibabel/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 27 +-------------
 2 files changed, 38 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/nibabel/default.nix

diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
new file mode 100644
index 000000000000..5aba6ffd71ec
--- /dev/null
+++ b/pkgs/development/python-modules/nibabel/default.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, numpy
+, nose
+, six
+}:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "nibabel";
+  version = "2.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1h6nhi1s2ab7sdyyl3qjnvlw0kggcnam7vn4b3z56ay20596kvhw";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    nose
+    six
+  ];
+
+  # Failing tests
+  # nibabel.tests.test_minc1.test_old_namespace
+  # nibabel.gifti.tests.test_parse_gifti_fast.test_parse_dataarrays
+  # nibabel.gifti.tests.test_giftiio.test_read_deprecated
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = http://nipy.org/nibabel/;
+    description = "Access a multitude of neuroimaging data formats";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ashgillman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 06a0433372e7..cabac4fc7176 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11319,32 +11319,7 @@ in {
     };
   });
 
-  nibabel = buildPythonPackage rec {
-    version = "2.2.0";
-    name = "nibabel-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/n/nibabel/${name}.tar.gz";
-      sha256 = "1h6nhi1s2ab7sdyyl3qjnvlw0kggcnam7vn4b3z56ay20596kvhw";
-    };
-
-    propagatedBuildInputs = with self; [
-      numpy
-      nose
-      six
-    ];
-
-    # Failing tests
-    # nibabel.tests.test_minc1.test_old_namespace
-    # nisext.tests.test_testers.test_back_tick
-    doCheck = false;
-
-    meta = {
-      homepage = http://nipy.org/nibabel/;
-      description = "Access a multitude of neuroimaging data formats";
-      license = licenses.mit;
-    };
-  };
+  nibabel = callPackage ../development/python-modules/nibabel {};
 
   nilearn = callPackage ../development/python-modules/nilearn {};
 
