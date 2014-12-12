From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: move to server/dns, update 1.4.22 to 1.5.1
Date: Fri, 12 Dec 2014 22:42:43 +0000
Message-ID: <5317.patch.a80d8df212b0@nixpkgs.nixlore.dev>
In-Reply-To: <5317@nixpkgs.nixlore.dev>
References: <5317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5317/commits/a80d8df212b0d5f0354f725ef51ab32b850dc3aa
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/unbound/default.nix      | 26 +++++++++++++++++++++++
 pkgs/tools/networking/unbound/default.nix | 23 --------------------
 pkgs/top-level/all-packages.nix           |  2 +-
 3 files changed, 27 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/servers/dns/unbound/default.nix
 delete mode 100644 pkgs/tools/networking/unbound/default.nix

diff --git a/pkgs/servers/dns/unbound/default.nix b/pkgs/servers/dns/unbound/default.nix
new file mode 100644
index 000000000000..0de38d9fa8d9
--- /dev/null
+++ b/pkgs/servers/dns/unbound/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, openssl, expat, libevent }:
+
+stdenv.mkDerivation rec {
+  name = "unbound-1.5.1";
+
+  src = fetchurl {
+    url = "http://unbound.net/downloads/${name}.tar.gz";
+    sha256 = "1v00k4b6m9wk0533s2jpg4rv9lhplh7zdp6vx2yyrmrbzc4jgy0g";
+  };
+
+  buildInputs = [ openssl expat libevent ];
+
+  configureFlags =
+    [ "--with-ssl=${openssl}"
+      "--with-libexpat=${expat}"
+      "--localstatedir=/var"
+    ];
+
+  meta = with stdenv.lib;
+    {  description = "Validating, recursive, and caching DNS resolver";
+       homepage = http://www.unbound.net;
+       license = licenses.bsd3;
+       maintainers = [ maintainers.emery ];
+       platforms = platforms.unix;
+    };
+}
diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
deleted file mode 100644
index 376717bbf7a8..000000000000
--- a/pkgs/tools/networking/unbound/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, fetchurl, openssl, expat, libevent }:
-
-stdenv.mkDerivation rec {
-  name = "unbound-1.4.22";
-
-  src = fetchurl {
-    url = "http://unbound.net/downloads/${name}.tar.gz";
-    sha256 = "17yjly9c00zfgbzvllqzjh668a4yk6vrinf47yrcs3hrna0m1bqw";
-  };
- 
-  buildInputs = [openssl expat libevent];
-
-  configureFlags = [ "--with-ssl=${openssl}" "--with-libexpat=${expat}"
-    "--localstatedir=/var" ];
-
-  meta = {
-    description = "Validating, recursive, and caching DNS resolver";
-    license = stdenv.lib.licenses.bsd3;
-    homepage = http://www.unbound.net;
-    maintainers = [ stdenv.lib.maintainers.emery ];
-    platforms = stdenv.lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c26ec0890637..f9861cfd709f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2715,7 +2715,7 @@ let
 
   unclutter = callPackage ../tools/misc/unclutter { };
 
-  unbound = callPackage ../tools/networking/unbound { };
+  unbound = callPackage ../servers/dns/unbound { };
 
   units = callPackage ../tools/misc/units { };
 
