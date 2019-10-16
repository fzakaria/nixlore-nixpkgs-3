From: "geistesk" <github.jyf300hj@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyscroll: init at 2.19.2
Date: Wed, 16 Oct 2019 20:55:25 +0000
Message-ID: <71257.patch.cdd90df72842@nixpkgs.nixlore.dev>
In-Reply-To: <71257@nixpkgs.nixlore.dev>
References: <71257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71257/commits/cdd90df728420dc295ad69f6dcfba69047748c5d
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyscroll/default.nix       | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyscroll/default.nix

diff --git a/pkgs/development/python-modules/pyscroll/default.nix b/pkgs/development/python-modules/pyscroll/default.nix
new file mode 100644
index 000000000000..e6f320b77a40
--- /dev/null
+++ b/pkgs/development/python-modules/pyscroll/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildPythonPackage, fetchPypi, pygame }:
+
+buildPythonPackage rec {
+  pname = "pyscroll";
+  version = "2.19.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "175d39rymnx3v3mcfjjkr1wv76nsl1s00z04nzsspklyk0ih2783";
+  };
+
+  propagatedBuildInputs = [ pygame ];
+
+  meta = with lib; {
+    homepage = "https://github.com/bitcraft/pyscroll";
+    description = "Python library for scrolling games with animated maps in pygame";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ geistesk ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e02241d3042..88dcab80dd2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1030,6 +1030,8 @@ in {
 
   pyschedule = callPackage ../development/python-modules/pyschedule { };
 
+  pyscroll = callPackage ../development/python-modules/pyscroll { };
+
   pyside = callPackage ../development/python-modules/pyside { };
 
   pysideShiboken = callPackage ../development/python-modules/pyside/shiboken.nix {
