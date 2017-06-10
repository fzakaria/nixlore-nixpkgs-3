From: =?utf-8?q?Tomasz_Czy=C5=BC?= <tomasz.czyz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peercoin: init 0.6.2
Date: Sat, 10 Jun 2017 22:36:10 +0000
Message-ID: <26508.patch.0d857af28673@nixpkgs.nixlore.dev>
In-Reply-To: <26508@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508/commits/0d857af286732eec77c038bcfb1bd5c3dab19e2e
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/default.nix  |  2 +
 pkgs/applications/altcoins/peercoin.nix | 54 +++++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/altcoins/peercoin.nix

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index 174ff96a1247..66ae9f4b89a7 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -74,4 +74,6 @@ rec {
 
   parity = callPackage ./parity { };
   parity-beta = callPackage ./parity/beta.nix { };
+
+  peercoin  = callPackage ./peercoin.nix { withGui = true; };
 }
diff --git a/pkgs/applications/altcoins/peercoin.nix b/pkgs/applications/altcoins/peercoin.nix
new file mode 100644
index 000000000000..37e8279f527c
--- /dev/null
+++ b/pkgs/applications/altcoins/peercoin.nix
@@ -0,0 +1,54 @@
+{ stdenv, fetchFromGitHub
+, pkgconfig, autoreconfHook
+, openssl, db48, boost, zlib, miniupnpc
+, protobuf, utillinux, qt4, qrencode
+, withGui, libevent }:
+
+with stdenv.lib;
+stdenv.mkDerivation rec {
+
+  name = "peercoin" + (toString (optional (!withGui) "d")) + "-" + version;
+  version = "0.6.2ppc";
+
+  src = fetchFromGitHub {
+    owner = "peercoin";
+    repo = "peercoin";
+    rev = "v${version}";
+    sha256 = "16wxwwrv83x0qjj4dndlkrpw9ril9j0rh6skp1q1xm5zyc0fx0xl";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ openssl db48 boost zlib
+                  miniupnpc utillinux protobuf libevent qt4 ]
+                  ++ optionals withGui [ qrencode ];
+
+  configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ]
+                     ++ optionals withGui [ "--with-gui=qt4" ];
+
+  buildPhase = ''
+    qmake
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp peercoin-qt $out/bin/
+  '';
+
+  meta = {
+    description = "A lite version of Bitcoin using scrypt as a proof-of-work algorithm";
+    longDescription= ''
+      Peercoin is a peer-to-peer Internet currency that enables instant payments
+      to anyone in the world. It is based on the Bitcoin protocol but differs
+      from Bitcoin in that it can be efficiently mined with consumer-grade hardware.
+      Litecoin provides faster transaction confirmations (2.5 minutes on average)
+      and uses a memory-hard, scrypt-based mining proof-of-work algorithm to target
+      the regular computers and GPUs most people already have.
+      The Litecoin network is scheduled to produce 84 million currency units.
+    '';
+    homepage = https://peercoin.org/;
+    platforms = platforms.unix;
+    license = licenses.mit;
+    maintainers = with maintainers; [ offline AndersonTorres ];  
+  };
+}
