From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3.pkgs.pyuca: init at 1.2
Date: Sat, 20 Oct 2018 00:10:56 +0000
Message-ID: <48726.patch.8592fffcbc40@nixpkgs.nixlore.dev>
In-Reply-To: <48726@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726/commits/8592fffcbc40f080c41467d09a3c16b4b578fa43
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyuca/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyuca/default.nix

diff --git a/pkgs/development/python-modules/pyuca/default.nix b/pkgs/development/python-modules/pyuca/default.nix
new file mode 100644
index 000000000000..1ac3c887a2bc
--- /dev/null
+++ b/pkgs/development/python-modules/pyuca/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, python
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pyuca";
+  version = "1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1clk53mbw232wmwpa1sz73asl82ar89hg34h306qrw178vkjyf4a";
+  };
+
+  checkPhase = ''
+    ${python.interpreter} ./test.py
+  '';
+
+  doCheck = false; # tests missing from PyPI (https://github.com/jtauber/pyuca/issues/21)
+
+  meta = with lib; {
+    description = "Python implementation of the Unicode Collation Algorithm";
+    homepage = http://github.com/jtauber/pyuca;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f883f6f22f96..d9b1c5dcbbf8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3818,6 +3818,8 @@ in {
 
   pytzdata = callPackage ../development/python-modules/pytzdata { };
 
+  pyuca = callPackage ../development/python-modules/pyuca { };
+
   pyutil = callPackage ../development/python-modules/pyutil { };
 
   pywal = callPackage ../development/python-modules/pywal { };
