From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ndn-cpp: init at 0.15
Date: Sat, 20 Oct 2018 21:57:25 +0000
Message-ID: <48760.patch.38a036520b1b@nixpkgs.nixlore.dev>
In-Reply-To: <48760@nixpkgs.nixlore.dev>
References: <48760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48760/commits/38a036520b1bca74aa6af3564652866b7aec7412
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/ndn-cpp/default.nix | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/ndn-cpp/default.nix

diff --git a/pkgs/development/libraries/ndn-cpp/default.nix b/pkgs/development/libraries/ndn-cpp/default.nix
new file mode 100644
index 000000000000..8ee80d9ca50d
--- /dev/null
+++ b/pkgs/development/libraries/ndn-cpp/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, openssl, doxygen, zlib, pkgconfig, protobuf }:
+let
+  version = "v0.15";
+in
+stdenv.mkDerivation {
+  name = "ndn-cpp-${version}";
+  src = fetchFromGitHub {
+    owner = "named-data";
+    repo = "ndn-cpp";
+    rev = "refs/tags/${version}";
+    sha256 = "0vqwdmyj5fqjgax6y831bbvdigmkrzba6i2dvk1xindyc8x7d8nc";
+  };
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ doxygen pkgconfig protobuf ];
+  buildInputs = [ openssl zlib ];
+  meta = with stdenv.lib; {
+    homepage = http://named-data.net/;
+    description = "A Named Data Neworking (NDN) client library";
+    longDescription = "NDN-CPP is a new implementation of a Named Data Networking client library written in C++ and C.
+      It is wire format compatible with the NDN-TLV encoding.";
+    license = licenses.lgpl3;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ maintainers.sjmackenzie ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98031dd6f0ce..3e5b26c291e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9167,6 +9167,8 @@ with pkgs;
 
   capnproto = callPackage ../development/libraries/capnproto { };
 
+  ndn-cpp = callPackage ../development/libraries/ndn-cpp { };
+
   ndn-cxx = callPackage ../development/libraries/ndn-cxx { };
 
   cddlib = callPackage ../development/libraries/cddlib {};
