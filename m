From: "Daniel Poelzleithner" <git@poelzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.brother_ql: init at 0.8.6
Date: Tue, 07 Aug 2018 23:26:42 +0000
Message-ID: <44646.patch.b606a67fb93d@nixpkgs.nixlore.dev>
In-Reply-To: <44646@nixpkgs.nixlore.dev>
References: <44646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44646/commits/b606a67fb93d506e94b4a030c14653fa69ed0ba5
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/brother_ql/default.nix     | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/brother_ql/default.nix

diff --git a/pkgs/development/python-modules/brother_ql/default.nix b/pkgs/development/python-modules/brother_ql/default.nix
new file mode 100644
index 000000000000..dfd1eeba8ad0
--- /dev/null
+++ b/pkgs/development/python-modules/brother_ql/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchPypi, buildPythonPackage
+, future, packbits, pillow, pyusb
+, pytest, mock }:
+
+buildPythonPackage rec {
+  pname = "brother_ql";
+  version = "0.8.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "d77fdfdf0ab61ca45b9599fc3270fe98faa16d992e4ce098c66ac7f722787b87";
+  };
+
+  propagatedBuildInputs = [ future packbits pillow pyusb ];
+
+  meta = with stdenv.lib; {
+    description = "Python package for the raster language protocol of the Brother QL series label printers (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800, QL-820NWB, QL-1050 and more)";
+    homepage = https://github.com/pklaus/brother_ql;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57b350e1fe9c..f3e71c1c2913 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -232,6 +232,8 @@ in {
 
   breathe = callPackage ../development/python-modules/breathe { };
 
+  brother_ql = callPackage ../development/python-modules/brother_ql { };
+
   browsermob-proxy = disabledIf isPy3k (callPackage ../development/python-modules/browsermob-proxy {});
 
   bugseverywhere = callPackage ../applications/version-management/bugseverywhere {};
