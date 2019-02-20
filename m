From: "pandaman64" <kointosudesuyo@infoseek.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python: marshmallow-polyfield: init at 3.2
Date: Wed, 20 Feb 2019 01:00:12 +0000
Message-ID: <56078.patch.99221c901cee@nixpkgs.nixlore.dev>
In-Reply-To: <56078@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078/commits/99221c901ceec6ac6822b03762bf9784e90ce7c9
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../marshmallow-polyfield/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/marshmallow-polyfield/default.nix

diff --git a/pkgs/development/python-modules/marshmallow-polyfield/default.nix b/pkgs/development/python-modules/marshmallow-polyfield/default.nix
new file mode 100644
index 000000000000..5acd4d15a693
--- /dev/null
+++ b/pkgs/development/python-modules/marshmallow-polyfield/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, six
+, marshmallow
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "marshmallow-polyfield";
+  version = "3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "72980cb9a43a7c750580b4b08e9d01a8cbd583e1f59360f1924a1ed60f065a4c";
+  };
+
+  propagatedBuildInputs = [
+    six
+    marshmallow
+  ];
+
+  checkInputs = [
+    pytest
+  ];
+
+  checkPhase = "py.test tests";
+
+  meta = {
+    homepage = "https://github.com/Bachmann1234/marshmallow-polyfield";
+    description = "An extension to marshmallow to allow for polymorphic fields";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandaman
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6cb127f96db..bf624787722e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3055,6 +3055,8 @@ in {
 
   marshmallow = callPackage ../development/python-modules/marshmallow { };
 
+  marshmallow-polyfield = callPackage ../development/python-modules/marshmallow-polyfield {};
+
   marshmallow-sqlalchemy = callPackage ../development/python-modules/marshmallow-sqlalchemy { };
 
   manuel = callPackage ../development/python-modules/manuel { };
