From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyxapi: disable for python 3.x
Date: Fri, 15 Sep 2017 22:27:15 +0000
Message-ID: <29442.patch.1b35a41d1ef5@nixpkgs.nixlore.dev>
In-Reply-To: <29442@nixpkgs.nixlore.dev>
References: <29442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29442/commits/1b35a41d1ef56fdb48730c587353f3b05ba9a945
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyxapi/default.nix         | 29 ++++++++++++++
 pkgs/top-level/python-packages.nix            | 38 +------------------
 2 files changed, 30 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyxapi/default.nix

diff --git a/pkgs/development/python-modules/pyxapi/default.nix b/pkgs/development/python-modules/pyxapi/default.nix
new file mode 100644
index 000000000000..41186baad148
--- /dev/null
+++ b/pkgs/development/python-modules/pyxapi/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, buildPythonPackage, fetchurl, isPy3k }:
+
+buildPythonPackage rec {
+  name = "PyXAPI-0.1";
+  disabled = isPy3k; # Module is only for Python2
+
+  src = fetchurl {
+    url = "http://www.pps.univ-paris-diderot.fr/~ylg/PyXAPI/${name}.tar.gz";
+    sha256 = "19lblwfq24bgsgfy7hhqkxdf4bxl40chcxdlpma7a0wfa0ngbn26";
+  };
+  configurePhase = "./configure";
+
+  meta = with stdenv.lib; {
+    description = "Python socket module extension & RFC3542 IPv6 Advanced Sockets API";
+    longDescription = ''
+        PyXAPI consists of two modules: `socket_ext' and `rfc3542'.
+        `socket_ext' extends the Python module `socket'. `socket' objects have
+        two new methods: `recvmsg' and `sendmsg'. It defines `ancillary data'
+        objects and some functions related to. `socket_ext' module also provides
+        functions to manage interfaces indexes defined in RFC3494 and not
+        available from standard Python module `socket'.
+        `rfc3542' is a full implementation of RFC3542 (Advanced Sockets
+        Application Program Interface (API) for IPv6).
+    '';
+    homepage = http://www.pps.univ-paris-diderot.fr/~ylg/PyXAPI/;
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ nckx ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc55c414aa05..bd3639021965 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18478,43 +18478,7 @@ in {
 
   pywinrm = callPackage ../development/python-modules/pywinrm { };
 
-  PyXAPI = stdenv.mkDerivation rec {
-    name = "PyXAPI-0.1";
-
-    src = pkgs.fetchurl {
-      url = "http://www.pps.univ-paris-diderot.fr/~ylg/PyXAPI/${name}.tar.gz";
-      sha256 = "19lblwfq24bgsgfy7hhqkxdf4bxl40chcxdlpma7a0wfa0ngbn26";
-    };
-
-    buildInputs = [ self.python ];
-
-    installPhase = ''
-      mkdir -p "$out/lib/${python.libPrefix}/site-packages"
-
-      export PYTHONPATH="$out/lib/${python.libPrefix}/site-packages:$PYTHONPATH"
-
-      ${python}/bin/${python.executable} setup.py install \
-        --install-lib=$out/lib/${python.libPrefix}/site-packages \
-        --prefix="$out"
-    '';
-
-    meta = with stdenv.lib; {
-      description = "Python socket module extension & RFC3542 IPv6 Advanced Sockets API";
-      longDescription = ''
-        PyXAPI consists of two modules: `socket_ext' and `rfc3542'.
-        `socket_ext' extends the Python module `socket'. `socket' objects have
-        two new methods: `recvmsg' and `sendmsg'. It defines `ancillary data'
-        objects and some functions related to. `socket_ext' module also provides
-        functions to manage interfaces indexes defined in RFC3494 and not
-        available from standard Python module `socket'.
-        `rfc3542' is a full implementation of RFC3542 (Advanced Sockets
-        Application Program Interface (API) for IPv6).
-      '';
-      homepage = http://www.pps.univ-paris-diderot.fr/~ylg/PyXAPI/;
-      license = licenses.gpl2Plus;
-      maintainers = with maintainers; [ nckx ];
-    };
-  };
+  PyXAPI = callPackage ../development/python-modules/pyxapi {};
 
   pyxattr = buildPythonPackage (rec {
     name = "pyxattr-0.5.1";
