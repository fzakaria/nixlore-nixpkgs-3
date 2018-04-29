From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] libkrb5: resolve infinite recursion
Date: Sun, 29 Apr 2018 20:12:49 +0000
Message-ID: <39683.patch.a7a6c2dc2252@nixpkgs.nixlore.dev>
In-Reply-To: <39683@nixpkgs.nixlore.dev>
References: <39683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39683/commits/a7a6c2dc225286ea7d69677787c198831086ec77
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5d0a8df8e9d..a82f8d51b020 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -224,6 +224,10 @@ with pkgs;
   # uses the curl from the previous bootstrap phase (e.g. a statically
   # linked curl in the case of stdenv-linux).
   fetchurlBoot = stdenv.fetchurlBoot;
+  krb5Boot = krb5.override {
+    fetchurl = fetchurlBoot;
+    openldap = null;
+  };
 
   fetchzip = callPackage ../build-support/fetchzip { };
 
@@ -1846,6 +1850,7 @@ with pkgs;
 
   curl = callPackage ../tools/networking/curl rec {
     fetchurl = fetchurlBoot;
+    kerberos = krb5Boot;
     http2Support = true;
     zlibSupport = true;
     sslSupport = zlibSupport;
@@ -8666,7 +8671,7 @@ with pkgs;
   cxxtest = callPackage ../development/libraries/cxxtest { };
 
   cyrus_sasl = callPackage ../development/libraries/cyrus-sasl {
-    kerberos = if stdenv.isFreeBSD then libheimdal else kerberos;
+    kerberos = if stdenv.isFreeBSD then libheimdal else krb5Boot;
   };
 
   # Make bdb5 the default as it is the last release under the custom
@@ -9540,12 +9545,7 @@ with pkgs;
     inherit (darwin) bootstrap_cmds;
   };
   krb5Full = krb5;
-  libkrb5 = krb5.override {
-    openldap = null;
-    libedit = null;
-    yacc = null;
-    fetchurl = fetchurlBoot;
-  };
+  libkrb5 = krb5;
 
   languageMachines = recurseIntoAttrs (import ../development/libraries/languagemachines/packages.nix { inherit callPackage; });
 
