From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: provide a default pager for "psql"
Date: Wed, 05 Feb 2014 10:21:08 +0000
Message-ID: <1681.patch.07f1af1f28bb@nixpkgs.nixlore.dev>
In-Reply-To: <1681@nixpkgs.nixlore.dev>
References: <1681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1681/commits/07f1af1f28bb2c5d938c85d5a1ab31114a39c8b9
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When psql is started without the environment variable $PAGER set, it
tries to run "more" from $PATH (or "less", if __CYGWIN__ was defined
during compilation). On NixOS, $PAGER is generally set to "less -R", but
when psql is run with sudo it is not set:

  $ sudo psql postgres
  psql (9.2.6)
  Type "help" for help.

  postgres=# \?
  sh: more: command not found
  postgres=#

One could of course run "sudo -E" or install "more" into a profile, but
I think it's better to provide a working default pager by compiling in
the full path to "less" (which is the default pager on NixOS). This is
what this commit does.

The closure size of postgresql (9.2) doesn't really change, it is 225
MiB before and after this change.
---
 pkgs/servers/sql/postgresql/8.4.x.nix | 7 ++++++-
 pkgs/servers/sql/postgresql/9.0.x.nix | 7 ++++++-
 pkgs/servers/sql/postgresql/9.1.x.nix | 7 ++++++-
 pkgs/servers/sql/postgresql/9.2.x.nix | 7 ++++++-
 pkgs/servers/sql/postgresql/9.3.x.nix | 7 ++++++-
 5 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/8.4.x.nix b/pkgs/servers/sql/postgresql/8.4.x.nix
index b027d0093e88..9eb18096f4eb 100644
--- a/pkgs/servers/sql/postgresql/8.4.x.nix
+++ b/pkgs/servers/sql/postgresql/8.4.x.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, ncurses, readline }:
+{ stdenv, fetchurl, zlib, ncurses, readline, less }:
 
 let version = "8.4.19"; in
 
@@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zlib ncurses readline ];
 
+  prePatch = ''
+    sed -e 's|#define DEFAULT_PAGER.*|#define DEFAULT_PAGER "${less}/bin/less"|' \
+        -i src/bin/psql/print.h
+  '';
+
   LC_ALL = "C";
 
   passthru = { inherit readline; };
diff --git a/pkgs/servers/sql/postgresql/9.0.x.nix b/pkgs/servers/sql/postgresql/9.0.x.nix
index 40878fc6e783..18167a714baf 100644
--- a/pkgs/servers/sql/postgresql/9.0.x.nix
+++ b/pkgs/servers/sql/postgresql/9.0.x.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, readline }:
+{ stdenv, fetchurl, zlib, readline, less }:
 
 let version = "9.0.15"; in
 
@@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zlib readline ];
 
+  prePatch = ''
+    sed -e 's|#define DEFAULT_PAGER.*|#define DEFAULT_PAGER "${less}/bin/less"|' \
+        -i src/bin/psql/print.h
+  '';
+
   LC_ALL = "C";
 
   passthru = {
diff --git a/pkgs/servers/sql/postgresql/9.1.x.nix b/pkgs/servers/sql/postgresql/9.1.x.nix
index 9eefe708798f..e157b8ccbf06 100644
--- a/pkgs/servers/sql/postgresql/9.1.x.nix
+++ b/pkgs/servers/sql/postgresql/9.1.x.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, readline }:
+{ stdenv, fetchurl, zlib, readline, less }:
 
 let version = "9.1.11"; in
 
@@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zlib readline ];
 
+  prePatch = ''
+    sed -e 's|#define DEFAULT_PAGER.*|#define DEFAULT_PAGER "${less}/bin/less"|' \
+        -i src/bin/psql/print.h
+  '';
+
   enableParallelBuilding = true;
 
   LC_ALL = "C";
diff --git a/pkgs/servers/sql/postgresql/9.2.x.nix b/pkgs/servers/sql/postgresql/9.2.x.nix
index 8f78dffb4ba3..c377d5c1fac4 100644
--- a/pkgs/servers/sql/postgresql/9.2.x.nix
+++ b/pkgs/servers/sql/postgresql/9.2.x.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, readline }:
+{ stdenv, fetchurl, zlib, readline, less }:
 
 let version = "9.2.6"; in
 
@@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
 
   patches = [ ./disable-resolve_symlinks.patch ];
 
+  prePatch = ''
+    sed -e 's|#define DEFAULT_PAGER.*|#define DEFAULT_PAGER "${less}/bin/less"|' \
+        -i src/bin/psql/print.h
+  '';
+
   installTargets = [ "install-world" ];
 
   LC_ALL = "C";
diff --git a/pkgs/servers/sql/postgresql/9.3.x.nix b/pkgs/servers/sql/postgresql/9.3.x.nix
index cb33c6f2921c..48325df38609 100644
--- a/pkgs/servers/sql/postgresql/9.3.x.nix
+++ b/pkgs/servers/sql/postgresql/9.3.x.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, readline }:
+{ stdenv, fetchurl, zlib, readline, less }:
 
 let version = "9.3.2"; in
 
@@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
 
   patches = [ ./disable-resolve_symlinks.patch ];
 
+  prePatch = ''
+    sed -e 's|#define DEFAULT_PAGER.*|#define DEFAULT_PAGER "${less}/bin/less"|' \
+        -i src/bin/psql/print.h
+  '';
+
   installTargets = [ "install-world" ];
 
   LC_ALL = "C";
