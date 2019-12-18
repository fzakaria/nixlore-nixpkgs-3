From: "Cameron Sanders" <csanders@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.colorgram: init at 1.2.0
Date: Wed, 18 Dec 2019 20:48:56 +0000
Message-ID: <75896.patch.368196ccebe5@nixpkgs.nixlore.dev>
In-Reply-To: <75896@nixpkgs.nixlore.dev>
References: <75896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75896/commits/368196ccebe5649199aad11cf582ab9eeab9d0f9
X-GitHub-Login: puzzelpunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colorgram/default.nix      | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/colorgram/default.nix

diff --git a/pkgs/development/python-modules/colorgram/default.nix b/pkgs/development/python-modules/colorgram/default.nix
new file mode 100644
index 000000000000..262699ec6dea
--- /dev/null
+++ b/pkgs/development/python-modules/colorgram/default.nix
@@ -0,0 +1,26 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pillow
+}:
+
+buildPythonPackage rec {
+  pname = "colorgram.py";
+  version = "1.2.0";
+
+  src = fetchPypi {
+    inherit pname;
+    inherit version;
+    sha256 = "e77766a5f9de7207bdef8f1c22a702cbf09630eae3bc46a450b9d9f12a7bfdbf";
+  };
+
+  propagatedBuildInputs = [ pillow ];
+
+  meta = with stdenv.lib; {
+    description = "A Python module for extracting colors from images. Get a palette of any picture!";
+    homepage = https://github.com/obskyr/colorgram.py;
+    license = licenses.mit;
+  };
+
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed66a20db53d..6c4ebf713bbd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1739,6 +1739,8 @@ in {
 
   colorclass = callPackage ../development/python-modules/colorclass {};
 
+  colorgram = callPackage ../development/python-modules/colorgram {};
+
   colorlog = callPackage ../development/python-modules/colorlog { };
 
   colorspacious = callPackage ../development/python-modules/colorspacious { };
