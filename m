From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] openldap: Fix build on gcc-5
Date: Mon, 11 May 2015 11:43:05 +0000
Message-ID: <7807.patch.58602f783728@nixpkgs.nixlore.dev>
In-Reply-To: <7807@nixpkgs.nixlore.dev>
References: <7807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7807/commits/58602f7837285f35bc76eb33df64c4ea296d0e0f
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/openldap/default.nix            |  3 +++
 .../libraries/openldap/gcc-5.patch            | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/openldap/gcc-5.patch

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index 3513d83e8679..0d0407922448 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ openssl cyrus_sasl db groff ];
 
+  # http://www.openldap.org/its/index.cgi/Build?id=8056;page=1
+  patches = [ ./gcc-5.patch ];
+
   configureFlags =
     [ "--enable-overlays"
       "--disable-dependency-tracking"   # speeds up one-time build
diff --git a/pkgs/development/libraries/openldap/gcc-5.patch b/pkgs/development/libraries/openldap/gcc-5.patch
new file mode 100644
index 000000000000..c85c35c0c711
--- /dev/null
+++ b/pkgs/development/libraries/openldap/gcc-5.patch
@@ -0,0 +1,21 @@
+diff -Naur openldap-2.4.40-orig/configure openldap-2.4.40/configure
+--- openldap-2.4.40-orig/configure	2014-09-18 21:48:49.000000000 -0400
++++ openldap-2.4.40/configure	2015-05-24 10:36:21.458674363 -0400
+@@ -20324,7 +20324,7 @@
+ __db_version DB_VERSION_MAJOR
+ 
+ _ACEOF
+-	set X `eval "$ac_cpp conftest.$ac_ext" | $EGREP __db_version` none none
++	set X `eval "$ac_cpp -P conftest.$ac_ext" | $EGREP __db_version` none none
+ 	ol_cv_bdb_major=${3}
+ 
+ fi
+@@ -20350,7 +20350,7 @@
+ __db_version DB_VERSION_MINOR
+ 
+ _ACEOF
+-	set X `eval "$ac_cpp conftest.$ac_ext" | $EGREP __db_version` none none
++	set X `eval "$ac_cpp -P conftest.$ac_ext" | $EGREP __db_version` none none
+ 	ol_cv_bdb_minor=${3}
+ 
+ fi
