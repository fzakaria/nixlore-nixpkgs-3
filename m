From: "Dan Haraj" <dan@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] portpicker: init at 1.2.0
Date: Wed, 18 Oct 2017 21:16:38 +0000
Message-ID: <30552.patch.2201774048ab@nixpkgs.nixlore.dev>
In-Reply-To: <30552@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552/commits/2201774048abc97318d9ab7fcc14728c14c148e4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/portpicker/default.nix     | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/portpicker/default.nix

diff --git a/pkgs/development/python-modules/portpicker/default.nix b/pkgs/development/python-modules/portpicker/default.nix
new file mode 100644
index 000000000000..3e753ab7e06b
--- /dev/null
+++ b/pkgs/development/python-modules/portpicker/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage
+, lib
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "portpicker";
+  version = "1.2.0";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0c1lm3i4yngi1qclb0hny19vwjd2si5k2qni30wcrnxqqasqak1y";
+  };
+
+  meta = {
+    description = "A library to choose unique available network ports.";
+    homepage = "https://github.com/google/python_portpicker";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ danharaj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c485e443df64..42245162f50d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3345,6 +3345,8 @@ in {
     '';
   };
 
+  portpicker = callPackage ../development/python-modules/portpicker { };
+
   pkginfo = buildPythonPackage rec {
     version = "1.3.2";
     name = "pkginfo-${version}";
