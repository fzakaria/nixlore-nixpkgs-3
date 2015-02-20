From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add jshon package
Date: Fri, 20 Feb 2015 08:17:23 +0000
Message-ID: <6469.patch.fa24a296be24@nixpkgs.nixlore.dev>
In-Reply-To: <6469@nixpkgs.nixlore.dev>
References: <6469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6469/commits/fa24a296be2471c0cde7828d4e55d8bfe0e4d999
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
index 000000000000..fa11671db0bd
--- /dev/null
+++ b/pkgs/development/tools/parsing/jshon/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, fetchFromGitHub, jansson }:
+
+stdenv.mkDerivation rec {
+  name = "jshon-20140712";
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
index 57052a39d6c2..ae4c01865f5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5913,6 +5913,8 @@ let
 
   jetty_util = callPackage ../development/libraries/java/jetty-util { };
 
+  jshon = callPackage ../development/tools/parsing/jshon { };
+
   json_glib = callPackage ../development/libraries/json-glib { };
 
   json-c-0-11 = callPackage ../development/libraries/json-c/0.11.nix { }; # vulnerable
