From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add OPcache. Mostly copied off of php-xcache
Date: Fri, 10 Jan 2014 16:47:50 +0000
Message-ID: <1487.patch.56771343e70d@nixpkgs.nixlore.dev>
In-Reply-To: <1487@nixpkgs.nixlore.dev>
References: <1487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1487/commits/56771343e70dce79dfe3eff31fe667b6fefd24e3
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 "pkgs/development/libraries/php-opcache/\\"   | 28 ++++++++++++++++++
 .../libraries/php-opcache/default.nix         | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 58 insertions(+)
 create mode 100644 "pkgs/development/libraries/php-opcache/\\"
 create mode 100644 pkgs/development/libraries/php-opcache/default.nix

diff --git "a/pkgs/development/libraries/php-opcache/\\" "b/pkgs/development/libraries/php-opcache/\\"
new file mode 100644
index 000000000000..a3a9b32ba7cb
--- /dev/null
+++ "b/pkgs/development/libraries/php-opcache/\\"
@@ -0,0 +1,28 @@
+{stdenv, fetchurl, php, autoconf, automake, libtool, m4 }:
+
+stdenv.mkDerivation rec {
+  name = "php-opcache-7.0.2";
+  
+  src = fetchurl {
+    url = http://pecl.php.net/get/zendopcache-7.0.2.tgz;
+    md5 = "45086010bc4f82f506c08be1c556941b";
+  };
+
+  preConfigure = ''
+    phpize
+
+    sed -i 's,^EXTENSION_DIR.*,'EXTENSION_DIR=$out/lib/php/extensions, configure
+  '';
+
+  configureFlags = [
+    "--with-php-config=${pkgs.php}/bin/php-config"
+  ];
+
+  buildInputs = [ php autoconf automake libtool m4 ];
+
+  meta = {
+    description = "The Zend OPcache provides faster PHP execution through opcode caching and optimization.";
+    homepage = http://pecl.php.net/package/ZendOpcache
+    license = "PHP";
+  };
+}
diff --git a/pkgs/development/libraries/php-opcache/default.nix b/pkgs/development/libraries/php-opcache/default.nix
new file mode 100644
index 000000000000..a04191d16eff
--- /dev/null
+++ b/pkgs/development/libraries/php-opcache/default.nix
@@ -0,0 +1,29 @@
+{stdenv, pkgs, fetchgit, php5_4, autoconf, automake, libtool, m4 }:
+
+stdenv.mkDerivation rec {
+  name = "php-opcache-7.0.2";
+  
+  src = fetchgit {
+    url = https://github.com/zendtech/ZendOptimizerPlus.git;
+    rev = "20971cd33d723f2be1b9e2bd5bf0c5ad07c4af81";
+    sha256 = "0lpfa4kdpz4f528jwydif6gn6kinv457dmkrjmp1szdsvpf3dlfy";
+  };
+
+  preConfigure = ''
+    phpize
+
+    sed -i 's,^EXTENSION_DIR.*,'EXTENSION_DIR=$out/lib/php/extensions, configure
+  '';
+
+  configureFlags = [
+    "--with-php-config=${pkgs.php5_4}/bin/php-config"
+  ];
+
+  buildInputs = [ php5_4 autoconf automake libtool m4 ];
+
+  meta = {
+    description = "The Zend OPcache provides faster PHP execution through opcode caching and optimization.";
+    homepage = http://pecl.php.net/package/ZendOpcache;
+    license = "PHP";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e922e79b7b0c..1f9c847f238a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3295,6 +3295,7 @@ let
   php5_5 = php.override { version = "5.5.x"; };
   php5_5fpm = php5_4.override { sapi = "fpm"; };
 
+  php_opcache = callPackage ../development/libraries/php-opcache { };
   # use php.apc/xcache/Xdebug instead
   # php_apc = callPackage ../development/libraries/php-apc { };
   # php_xcache = callPackage ../development/libraries/php-xcache { };
