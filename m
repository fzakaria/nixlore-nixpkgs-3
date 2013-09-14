From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add libbitcoin 1.0.10
Date: Sat, 14 Sep 2013 08:45:06 +0000
Message-ID: <964.patch.cfe9a3045fd6@nixpkgs.nixlore.dev>
In-Reply-To: <964@nixpkgs.nixlore.dev>
References: <964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/964/commits/cfe9a3045fd6ce7489fffe94b207e7c28efcb842
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libbitcoin/default.nix          | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/libbitcoin/default.nix

diff --git a/pkgs/development/libraries/libbitcoin/default.nix b/pkgs/development/libraries/libbitcoin/default.nix
new file mode 100644
index 000000000000..0e675d85d3f2
--- /dev/null
+++ b/pkgs/development/libraries/libbitcoin/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, pkgconfig, automake, autoconf, libtool, curl, leveldb,
+  protobuf, boost
+}:
+
+let version = "1.0.10"; in
+
+stdenv.mkDerivation {
+  name = "libbitcoin-${version}";
+
+  src = fetchurl {
+    url = "http://libbitcoin.dyne.org/download/libbitcoin-1.0.10.tar.bz2";
+    sha256 = "2b8b5e6772b0872cc186b08a3e0ebdaaf4c9f06fb7192ba9414f6e67f083c06d";
+  };
+
+  buildInputs = [ pkgconfig automake autoconf libtool curl leveldb protobuf boost ];
+
+  preConfigure = "autoreconf -i";
+  configureFlags = "--enable-leveldb";
+
+  meta = {
+    homepage = https://github.com/spesmilo/libbitcoin;
+    description = "asynchronous C++ library for Bitcoin";
+    license = stdenv.lib.licenses.agpl3;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8396fd60c1a8..4c6339f66587 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4510,6 +4510,10 @@ let
 
   libbs2b = callPackage ../development/libraries/audio/libbs2b { };
 
+  libbitcoin = callPackage ../development/libraries/libbitcoin {
+    stdenv = overrideGCC stdenv gcc47;
+  };
+
   libcaca = callPackage ../development/libraries/libcaca { };
 
   libcanberra = callPackage ../development/libraries/libcanberra { };
