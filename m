From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pythonPackages.pyalsaaudio: init at 0.8.4
Date: Sat, 03 Mar 2018 14:20:07 +0000
Message-ID: <36248.patch.65426fae2ab1@nixpkgs.nixlore.dev>
In-Reply-To: <36248@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248/commits/65426fae2ab1e244e0b334eaf651291fd7804275
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyalsaaudio/default.nix    | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyalsaaudio/default.nix

diff --git a/pkgs/development/python-modules/pyalsaaudio/default.nix b/pkgs/development/python-modules/pyalsaaudio/default.nix
new file mode 100644
index 000000000000..ee5857fbb65d
--- /dev/null
+++ b/pkgs/development/python-modules/pyalsaaudio/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchPypi, buildPythonPackage
+, alsaLib }:
+
+buildPythonPackage rec {
+  pname = "pyalsaaudio";
+  version = "0.8.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "84e8f8da544d7f4bd96479ce4a237600077984d9be1d7f16c1d9a492ecf50085";
+  };
+
+  buildInputs = [ alsaLib ];
+
+  # it requires physical hardware for testing
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "ALSA bindings";
+    homepage = http://larsimmisch.github.io/pyalsaaudio;
+    license = licenses.psfl;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c17112e623c0..8562bb076cfc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2801,6 +2801,7 @@ in {
 
   openidc-client = callPackage ../development/python-modules/openidc-client/default.nix {};
 
+  pyalsaaudio = callPackage ../development/python-modules/pyalsaaudio {};
 
   idna = callPackage ../development/python-modules/idna { };
 
