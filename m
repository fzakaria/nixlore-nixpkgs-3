From: "SLNOS" <anonymous@wired>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pythonPackages: mpv: 0.1 -> 0.3.4
Date: Tue, 05 Sep 2017 11:35:03 +0000
Message-ID: <29017.patch.0c5901c5c7e6@nixpkgs.nixlore.dev>
In-Reply-To: <29017@nixpkgs.nixlore.dev>
References: <29017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29017/commits/0c5901c5c7e62de8195d1b3c46928a5af155984b
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mpv/default.nix            | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 19 +----------
 2 files changed, 33 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/python-modules/mpv/default.nix

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
new file mode 100644
index 000000000000..6fa162f3f92a
--- /dev/null
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, buildPythonPackage, fetchFromGitHub, pkgs, youtube-dl }:
+
+buildPythonPackage rec {
+  name = "mpv-${version}";
+  version = "0.3.4";
+
+  src = fetchFromGitHub {
+    owner = "jaseg";
+    repo = "python-mpv";
+    rev = "v${version}";
+    sha256 = "0rf1yinqql9y3h9r3pdcziqjn23dqcwyk26xwrbi38zhqck2s146";
+  };
+
+  buildInputs = [ pkgs.mpv ];
+
+  propagatedBuildInputs = [ youtube-dl ];
+
+  patchPhase = ''
+    substituteInPlace mpv.py \
+      --replace "ctypes.util.find_library('mpv')" '"${pkgs.mpv}/lib/libmpv.so"'
+  '';
+
+  # no tests
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "A python interface to the mpv media player";
+    homepage = src.meta.homepage;
+    license = licenses.agpl3;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65a900807e74..2f78cb4b44ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12986,24 +12986,7 @@ in {
     };
   };
 
-  mpv = buildPythonPackage rec {
-    name = "mpv-0.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/m/mpv/${name}.tar.gz";
-      sha256 = "0b9kd70mshdr713f3l1lbnz1q0vlg2y76h5d8liy1bzqm7hjcgfw";
-    };
-    buildInputs = [ pkgs.mpv ];
-    patchPhase = "substituteInPlace mpv.py --replace libmpv.so ${pkgs.mpv}/lib/libmpv.so";
-
-    meta = with pkgs.stdenv.lib; {
-      description = "A python interface to the mpv media player";
-      homepage = "https://github.com/jaseg/python-mpv";
-      license = licenses.agpl3;
-    };
-
-  };
-
+  mpv = callPackage ../development/python-modules/mpv { };
 
   mrbob = buildPythonPackage rec {
     name = "mrbob-${version}";
