From: "Tim Dysinger" <tim@dysinger.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Jansson C JSON lib
Date: Sat, 11 May 2013 21:53:29 +0000
Message-ID: <525.patch.c2c129d37801@nixpkgs.nixlore.dev>
In-Reply-To: <525@nixpkgs.nixlore.dev>
References: <525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525/commits/c2c129d378014de5b274d88a7c5d384b85ace925
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jansson/default.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix                |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/libraries/jansson/default.nix

diff --git a/pkgs/development/libraries/jansson/default.nix b/pkgs/development/libraries/jansson/default.nix
new file mode 100644
index 000000000000..a1f9983abe2c
--- /dev/null
+++ b/pkgs/development/libraries/jansson/default.nix
@@ -0,0 +1,16 @@
+{stdenv, fetchurl}:
+
+stdenv.mkDerivation rec {
+  name = "jansson-2.4";
+
+  src = fetchurl {
+    url = "http://www.digip.org/jansson/releases/${name}.tar.gz";
+    sha256 = "1fcbd1ac3d8b610644acf86a5731d760bb228c9acbace20a2ad0f23baec79b41";
+  };
+
+  meta = {
+    homepage = "http://www.digip.org/jansson/";
+    description = "Jansson is a C library for encoding, decoding and manipulating JSON data.";
+    license = "MIT";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e4bf193a958..0b7defa9a229 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4111,6 +4111,8 @@ let
 
   jama = callPackage ../development/libraries/jama { };
 
+  jansson = callPackage ../development/libraries/jansson { };
+
   jbig2dec = callPackage ../development/libraries/jbig2dec { };
 
   jetty_gwt = callPackage ../development/libraries/java/jetty-gwt { };
