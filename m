From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.ecos: init at 2.0.7.post1
Date: Sun, 14 Apr 2019 20:23:37 +0000
Message-ID: <59518.patch.a95ad69ae1e6@nixpkgs.nixlore.dev>
In-Reply-To: <59518@nixpkgs.nixlore.dev>
References: <59518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59518/commits/a95ad69ae1e6ceacedfe658261c6179e497a6431
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ecos/default.nix           | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/ecos/default.nix

diff --git a/pkgs/development/python-modules/ecos/default.nix b/pkgs/development/python-modules/ecos/default.nix
new file mode 100644
index 000000000000..1fb62d49ccb7
--- /dev/null
+++ b/pkgs/development/python-modules/ecos/default.nix
@@ -0,0 +1,24 @@
+{ buildPythonPackage, fetchPypi, lib, numpy, scipy, nose }:
+
+buildPythonPackage rec {
+  pname = "ecos";
+  version = "2.0.7.post1";
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+  ];
+  checkInputs = [ nose ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0n67plhclbsxqi23is8rj62vv3d75nnwzhsmya9jlbpknd10zsc3";
+  };
+
+  meta = {
+    description = "This is the Python package for ECOS: Embedded Cone Solver";
+    homepage = https://github.com/embotech/ecos;
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.teh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a610ef51d8c6..25b8d1d64742 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -535,6 +535,8 @@ in {
 
   ewmh = callPackage ../development/python-modules/ewmh { };
 
+  ecos = callPackage ../development/python-modules/ecos { };
+
   exchangelib = callPackage ../development/python-modules/exchangelib { };
 
   dbus-python = callPackage ../development/python-modules/dbus {
