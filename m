From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Adds secretstorage python module
Date: Sun, 03 Sep 2017 02:52:14 +0000
Message-ID: <28916.patch.4fabbcef1354@nixpkgs.nixlore.dev>
In-Reply-To: <28916@nixpkgs.nixlore.dev>
References: <28916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28916/commits/4fabbcef13540b0a45bc39e662c04c6a6603e90c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/secretstorage/default.nix  | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/secretstorage/default.nix

diff --git a/pkgs/development/python-modules/secretstorage/default.nix b/pkgs/development/python-modules/secretstorage/default.nix
new file mode 100644
index 000000000000..5144efe16657
--- /dev/null
+++ b/pkgs/development/python-modules/secretstorage/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, lib, pkgs, buildPythonPackage, dbus-python, python, cryptography }:
+
+buildPythonPackage rec {
+  pname = "secretstorage";
+  version = "2.3.1";
+  name = "${pname}-${version}";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "mitya57";
+    repo = "secretstorage";
+    rev = "2636a47b45aff51a21dfaf1cbd9f1f3c1347f7f4";
+    sha256 = "1xs35ywqxxriwhm79kvivad0hszcm4ah29v34vbshlqvc66qr171";
+  };
+
+  postPatch = "patchShebangs .";
+  propagatedBuildInputs = [ dbus-python cryptography ];
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/mitya57/secretstorage";
+    description = "Python bindings to FreeDesktop.org Secret Service API";
+    license = lib.licenses.bsdOriginal;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d89d6bd8d76..6049cbd35e9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21364,6 +21364,8 @@ in {
     };
   };
 
+  secretstorage = callPackage ../development/python-modules/secretstorage { };
+
   semantic = buildPythonPackage rec {
     name = "semantic-1.0.3";
 
