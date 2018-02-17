From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] pebble-sdk: Use old progressbar2; version 3 isn't backwards compatible.
Date: Sat, 17 Feb 2018 20:26:20 +0000
Message-ID: <35083.patch.ea0424a78f1a@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083/commits/ea0424a78f1a553d886514dfd2e3309349873a4a
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/pebblesdk/default.nix |  2 +-
 .../mobile/pebblesdk/pebble-libs.nix          | 20 +++++++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/pebblesdk/default.nix b/pkgs/development/mobile/pebblesdk/default.nix
index cdd3d843172f..1c4e76ca5832 100644
--- a/pkgs/development/mobile/pebblesdk/default.nix
+++ b/pkgs/development/mobile/pebblesdk/default.nix
@@ -8,7 +8,7 @@ let
   pebble-rpath = lib.makeLibraryPath [ freetype zlib stdenv.cc.cc.lib ];
   pebble-libs = import ./pebble-libs.nix { inherit lib fetchurl python27; };
   pythonEnv = (python27.withPackages (ps: with ps; builtins.attrValues pebble-libs ++
-    [ colorama httplib2 oauth2client packaging progressbar2 pyasn1 pygeoip
+    [ colorama httplib2 oauth2client packaging pyasn1 pygeoip
       pyparsing pyqrcode requests virtualenv websocket_client wrapPython ]));
 in
 stdenv.mkDerivation rec {
diff --git a/pkgs/development/mobile/pebblesdk/pebble-libs.nix b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
index 6ab37619f580..c166504c4fd5 100644
--- a/pkgs/development/mobile/pebblesdk/pebble-libs.nix
+++ b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
@@ -58,4 +58,24 @@ rec {
       description = "A Pebble phone app simulator written in Python";
     };
   };
+
+  # progressbar2 version 3 has incompatible changes, so use an old version here
+  progressbar2 = buildPythonPackage rec {
+    pname = "progressbar2";
+    version = "2.7.3";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "155pf01ca6jrl9jyjr80fprnzjy33mxrnsdj1pjwiqzbab3zyrl3";
+
+    };
+
+    nativeBuildInputs = [ pytestrunner ];
+
+    meta = with stdenv.lib; {
+      homepage = https://progressbar-2.readthedocs.io/en/latest/;
+      description = "Text progressbar library for python";
+      license = licenses.bsd3;
+    };
+  };
 }
