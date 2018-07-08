From: "Wayne Warren" <wayne.warren.s@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Move dnscrypt-proxy 1.x version to 1.x directory.
Date: Sun, 08 Jul 2018 16:46:31 +0000
Message-ID: <43227.patch.c4e33694d616@nixpkgs.nixlore.dev>
In-Reply-To: <43227@nixpkgs.nixlore.dev>
References: <43227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43227/commits/c4e33694d616a277dd9a45a1b6692bf9d6c9d7bd
X-GitHub-Login: waynr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/dnscrypt-proxy/1.x/default.nix | 37 +++++++++++++++++++
 .../networking/dnscrypt-proxy/default.nix     | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/tools/networking/dnscrypt-proxy/1.x/default.nix
 delete mode 100644 pkgs/tools/networking/dnscrypt-proxy/default.nix

diff --git a/pkgs/tools/networking/dnscrypt-proxy/1.x/default.nix b/pkgs/tools/networking/dnscrypt-proxy/1.x/default.nix
new file mode 100644
index 000000000000..6120b821bf41
--- /dev/null
+++ b/pkgs/tools/networking/dnscrypt-proxy/1.x/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchurl, pkgconfig, libsodium, ldns, openssl, systemd }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "dnscrypt-proxy-${version}";
+  version = "1.9.5";
+
+  src = fetchurl {
+    url = "https://launchpad.net/ubuntu/+archive/primary/+files/${name}.orig.tar.gz";
+    sha256 = "1dhvklr4dg2vlw108n11xbamacaryyg3dbrg629b76lp7685p7z8";
+  };
+
+  enableParallelBuilding = true;
+
+  configureFlags = optional stdenv.isLinux "--with-systemd";
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  # <ldns/ldns.h> depends on <openssl/ssl.h>
+  buildInputs = [ libsodium openssl.dev ldns ] ++ optional stdenv.isLinux systemd;
+
+  postInstall = ''
+    # Previous versions required libtool files to load plugins; they are
+    # now strictly optional.
+    rm $out/lib/dnscrypt-proxy/*.la
+  '';
+
+  meta = {
+    description = "A tool for securing communications between a client and a DNS resolver";
+    homepage = https://dnscrypt.org/;
+    license = licenses.isc;
+    maintainers = with maintainers; [ joachifm jgeerds ];
+    # upstream claims OSX support, but Hydra fails
+    platforms = platforms.linux; # Maybe other non-darwin Unix
+  };
+}
diff --git a/pkgs/tools/networking/dnscrypt-proxy/default.nix b/pkgs/tools/networking/dnscrypt-proxy/default.nix
deleted file mode 100644
index 6120b821bf41..000000000000
--- a/pkgs/tools/networking/dnscrypt-proxy/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, libsodium, ldns, openssl, systemd }:
-
-with stdenv.lib;
-
-stdenv.mkDerivation rec {
-  name = "dnscrypt-proxy-${version}";
-  version = "1.9.5";
-
-  src = fetchurl {
-    url = "https://launchpad.net/ubuntu/+archive/primary/+files/${name}.orig.tar.gz";
-    sha256 = "1dhvklr4dg2vlw108n11xbamacaryyg3dbrg629b76lp7685p7z8";
-  };
-
-  enableParallelBuilding = true;
-
-  configureFlags = optional stdenv.isLinux "--with-systemd";
-
-  nativeBuildInputs = [ pkgconfig ];
-
-  # <ldns/ldns.h> depends on <openssl/ssl.h>
-  buildInputs = [ libsodium openssl.dev ldns ] ++ optional stdenv.isLinux systemd;
-
-  postInstall = ''
-    # Previous versions required libtool files to load plugins; they are
-    # now strictly optional.
-    rm $out/lib/dnscrypt-proxy/*.la
-  '';
-
-  meta = {
-    description = "A tool for securing communications between a client and a DNS resolver";
-    homepage = https://dnscrypt.org/;
-    license = licenses.isc;
-    maintainers = with maintainers; [ joachifm jgeerds ];
-    # upstream claims OSX support, but Hydra fails
-    platforms = platforms.linux; # Maybe other non-darwin Unix
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c49b6f47970..6afa21cc10bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2012,7 +2012,7 @@ with pkgs;
 
   djbdns = callPackage ../tools/networking/djbdns { };
 
-  dnscrypt-proxy = callPackage ../tools/networking/dnscrypt-proxy { };
+  dnscrypt-proxy = callPackage ../tools/networking/dnscrypt-proxy/1.x { };
 
   dnscrypt-wrapper = callPackage ../tools/networking/dnscrypt-wrapper { };
 
