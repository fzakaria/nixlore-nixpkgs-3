From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dogecoin client
Date: Sat, 25 Jan 2014 21:49:26 +0000
Message-ID: <1597.patch.d6f83e4e939a@nixpkgs.nixlore.dev>
In-Reply-To: <1597@nixpkgs.nixlore.dev>
References: <1597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1597/commits/d6f83e4e939a5e5344d2936c248cedebd60d73f1
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, such coin, much shiba, very rich
---
 pkgs/applications/misc/dogecoin/default.nix | 37 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/misc/dogecoin/default.nix

diff --git a/pkgs/applications/misc/dogecoin/default.nix b/pkgs/applications/misc/dogecoin/default.nix
new file mode 100644
index 000000000000..dad193dbc280
--- /dev/null
+++ b/pkgs/applications/misc/dogecoin/default.nix
@@ -0,0 +1,37 @@
+{ fetchurl, stdenv, openssl, db4, boost, zlib, miniupnpc, qt4, qrencode }:
+
+stdenv.mkDerivation rec {
+  version = "1.4";
+  name = "dogecoin-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/dogecoin/dogecoin/archive/1.4.tar.gz";
+    sha256 = "4af983f182976c98f0e32d525083979c9509b28b7d6faa0b90c5bd40b71009cc";
+  };
+
+  buildInputs = [ openssl db4 boost zlib miniupnpc qt4 qrencode ];
+
+  configurePhase = "";
+
+  buildPhase = ''
+    qmake
+    make
+    cd src
+    make -f makefile.unix USE_UPNP=1 USE_IPV6=1 USE_QRCODE=1
+    cd -
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp src/dogecoind $out/bin
+    cp dogecoin-qt $out/bin
+  '';
+
+  meta = {
+      description = "Wow, such coin, much shiba, very rich";
+      longDescription= "wow";
+      homepage = "http://www.dogecoin.com/";
+      maintainers = [ stdenv.lib.maintainers.edwtjo ];
+      license = "MIT";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a36bb3f1295c..88ec6d7fbc8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7523,6 +7523,8 @@ let
     inherit (xlibs) libX11;
   };
 
+  dogecoin = callPackage ../applications/misc/dogecoin { };
+
   doodle = callPackage ../applications/search/doodle { };
 
   dunst = callPackage ../applications/misc/dunst { };
