From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Added openconnect
Date: Tue, 04 Jun 2013 18:55:47 +0000
Message-ID: <590.patch.fa256e4f9f4f@nixpkgs.nixlore.dev>
In-Reply-To: <590@nixpkgs.nixlore.dev>
References: <590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590/commits/fa256e4f9f4fe05f77467f08a51402850f07f6ca
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/networking/openconnect.nix

diff --git a/pkgs/tools/networking/openconnect.nix b/pkgs/tools/networking/openconnect.nix
new file mode 100644
index 000000000000..d15b4cb59df3
--- /dev/null
+++ b/pkgs/tools/networking/openconnect.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, pkgconfig, vpnc, openssl, libxml2 } :
+
+stdenv.mkDerivation rec {
+  name = "openconnect-5.00";
+
+  src = fetchurl {
+    urls = [
+      "ftp://ftp.infradead.org/pub/openconnect/${name}.tar.gz"
+    ];
+    sha256 = "8bacd8d00b2c0ecf35594a8417e695b5ed3a7757467f22f980134de81ee7713a";
+  };
+
+  preConfigure = ''
+      export PKG_CONFIG=${pkgconfig}/bin/pkg-config
+      export LIBXML2_CFLAGS="-I ${libxml2}/include/libxml2"
+      export LIBXML2_LIBS="-L${libxml2}/lib -lxml2"
+      export CFLAGS="-D NO_BROKEN_DTLS_CHECK $CFLAGS"
+    '';
+
+  configureFlags = [
+    "--with-vpnc-script=${vpnc}/etc/vpnc/vpnc-script"
+    "--disable-nls"
+
+  ];
+
+  propagatedBuildInputs = [ vpnc openssl libxml2 ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e5cfaf35784..624539ba7f10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1784,6 +1784,8 @@ let
 
   vpnc = callPackage ../tools/networking/vpnc { };
 
+  openconnect = callPackage ../tools/networking/openconnect.nix { };
+
   vtun = callPackage ../tools/networking/vtun { };
 
   wbox = callPackage ../tools/networking/wbox {};
