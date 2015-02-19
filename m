From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add jshon package
Date: Thu, 19 Feb 2015 14:49:38 +0000
Message-ID: <6455.patch.78d45922b7ce@nixpkgs.nixlore.dev>
In-Reply-To: <6455@nixpkgs.nixlore.dev>
References: <6455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6455/commits/78d45922b7ceacf557d3e2dd93b16bed329dd742
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jshon is a JSON parser designed for maximum convenience within the
shell (http://kmkeen.com/jshon).
---
 .../tools/parsing/jshon/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/jshon/default.nix

diff --git a/pkgs/development/tools/parsing/jshon/default.nix b/pkgs/development/tools/parsing/jshon/default.nix
new file mode 100644
index 000000000000..34a882dfd1e0
--- /dev/null
+++ b/pkgs/development/tools/parsing/jshon/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, fetchFromGitHub, jansson }:
+
+stdenv.mkDerivation rec {
+  name = "jshon-${lib.strings.substring 0 7 rev}";
+
+  rev = "a61d7f2f85f4627bc3facdf951746f0fd62334b7";
+  sha256 = "b0365e58553b9613a5636545c5bfd4ad05ab5024f192e1cb1d1824bae4e1a380";
+
+  src = fetchFromGitHub {
+    inherit rev sha256;
+    owner = "keenerd";
+    repo = "jshon";
+  };
+
+  buildInputs = [ jansson ];
+
+  patchPhase = 
+    ''
+      substituteInPlace Makefile --replace "/usr/" "/"
+    '';
+
+  preInstall = 
+    ''
+      export DESTDIR=$out
+    '';
+
+  meta = with lib; {
+    homepage = http://kmkeen.com/jshon;
+    description = "JSON parser designed for maximum convenience within the shell.";
+    license = licenses.free;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ rushmorem ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aed64994cee0..3522b97b58cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5912,6 +5912,8 @@ let
 
   jetty_util = callPackage ../development/libraries/java/jetty-util { };
 
+  jshon = callPackage ../development/tools/parsing/jshon { };
+
   json_glib = callPackage ../development/libraries/json-glib { };
 
   json-c-0-11 = callPackage ../development/libraries/json-c/0.11.nix { }; # vulnerable
