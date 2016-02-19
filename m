From: "Jinjing Wang" <nfjinjing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-libev: init at 2.4.5
Date: Fri, 19 Feb 2016 12:07:56 +0000
Message-ID: <13123.patch.6f466c9dad0c@nixpkgs.nixlore.dev>
In-Reply-To: <13123@nixpkgs.nixlore.dev>
References: <13123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13123/commits/6f466c9dad0cc3f3a84e5fc2199131d6b8e2694b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/shadowsocks-libev/default.nix  | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/networking/shadowsocks-libev/default.nix

diff --git a/pkgs/tools/networking/shadowsocks-libev/default.nix b/pkgs/tools/networking/shadowsocks-libev/default.nix
new file mode 100644
index 000000000000..e49f2e5dd63a
--- /dev/null
+++ b/pkgs/tools/networking/shadowsocks-libev/default.nix
@@ -0,0 +1,42 @@
+{ withPolarSSL ? false
+, stdenv, fetchurl, zlib
+, openssl ? null
+, polarssl ? null
+}:
+
+let
+
+  version = "2.4.5";
+  sha256 = "08bf7f240ee39fa700aac636ca84b65f2f0cfbcfa63a0783afb05872940067e2";
+
+in
+
+stdenv.mkDerivation rec {
+  inherit version;
+  name = "shadowsocks-libev-${version}";
+  src = fetchurl {
+    url = "https://github.com/shadowsocks/shadowsocks-libev/archive/v${version}.tar.gz";
+    inherit sha256;
+  };
+
+  buildInputs = [ zlib ]
+                ++ stdenv.lib.optional (!withPolarSSL) openssl
+                ++ stdenv.lib.optional withPolarSSL polarssl;
+
+  configureFlags = stdenv.lib.optional (withPolarSSL)
+                     [ "--with-crypto-library=polarssl"
+                       "--with-polarssl=${polarssl}"
+                     ];
+
+  meta = {
+    description = "A lightweight secured SOCKS5 proxy";
+    longDescription = ''
+      Shadowsocks-libev is a lightweight secured SOCKS5 proxy for embedded devices and low-end boxes.
+      It is a port of Shadowsocks created by @clowwindy, which is maintained by @madeye and @linusyang.
+    '';
+    homepage = https://github.com/shadowsocks/shadowsocks-libev;
+    license = stdenv.lib.licenses.gpl3Plus;
+    maintainers = [ stdenv.lib.maintainers.nfjinjing ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38d8bf296423..c6366ea85a64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3133,6 +3133,8 @@ let
 
   sg3_utils = callPackage ../tools/system/sg3_utils { };
 
+  shadowsocks-libev = callPackage ../tools/networking/shadowsocks-libev { };
+
   sharutils = callPackage ../tools/archivers/sharutils { };
 
   shotwell = callPackage ../applications/graphics/shotwell {
