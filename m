From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.xapian: init -> 1.4.9
Date: Sat, 03 Nov 2018 00:31:14 +0000
Message-ID: <49662.patch.f9debdad861a@nixpkgs.nixlore.dev>
In-Reply-To: <49662@nixpkgs.nixlore.dev>
References: <49662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49662/commits/f9debdad861a851198bc98a0b22da7707c4c762f
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/xapian/bindings/python.nix      | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/libraries/xapian/bindings/python.nix

diff --git a/pkgs/development/libraries/xapian/bindings/python.nix b/pkgs/development/libraries/xapian/bindings/python.nix
new file mode 100644
index 000000000000..22af1babde64
--- /dev/null
+++ b/pkgs/development/libraries/xapian/bindings/python.nix
@@ -0,0 +1,42 @@
+{ stdenv, lib, fetchurl, pkgconfig, xapian, python, pythonPackages, isPy3k
+, zlib, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "xapian-bindings";
+  inherit (xapian) version;
+
+  src = fetchurl {
+    url = "https://oligarchy.co.uk/xapian/${version}/${pname}-${version}.tar.xz";
+    sha256 = "0ll3z3418r7bzxs4kyini2cbci5xl8i5scl3wyx88s2v4ak56bcz";
+  };
+
+  buildInputs = [ xapian pythonPackages.sphinx zlib ];
+  nativeBuildInputs = [ pkgconfig ];
+
+  configurePhase = ''./configure PYTHON${lib.optionalString (!isPy3k) "2"}${lib.optionalString (isPy3k) "3"}=${python}/bin/${python.executable} --prefix=$out PYTHON_LIB="$out/lib/${python.libPrefix}"'';
+
+  buildPhase = ''
+    mkdir -p $out/lib/${python.libPrefix}
+    make
+  '';
+
+  installPhase = ''
+    make install
+  '';
+
+  doCheck = (!isPy3k);
+
+  checkPhase = ''
+    cd python${lib.optionalString (isPy3k) "3"}$ 
+    export PYTHONPATH=$PYTHONPATH:$out/lib/${python.libPrefix}
+    ${python}/bin/${python.executable} smoketest.py
+    ${python}/bin/${python.executable} pythontest.py
+  '';
+
+  meta = with lib; {
+    description = "Python Bindings for Xapian";
+    homepage = https://xapian.org/;
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ leenaars ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be51e0673e4c..1e5a6069e464 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2828,6 +2828,8 @@ in {
 
   colored = callPackage ../development/python-modules/colored { };
 
+  xapian-bindings = callPackage ../development/libraries/xapian/bindings/python.nix { };
+
   xdis = callPackage ../development/python-modules/xdis { };
 
   xnd = callPackage ../development/python-modules/xnd { };
