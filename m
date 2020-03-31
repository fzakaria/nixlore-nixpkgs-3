From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Clean up & update samba things
Date: Tue, 31 Mar 2020 18:00:09 +0000
Message-ID: <83832.c606782807@nixpkgs.nixlore.dev>
In-Reply-To: <83832@nixpkgs.nixlore.dev>
References: <83832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83832#issuecomment-606782807
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked samba on home server - working.
And used this patch:
```
diff --git a/pkgs/development/libraries/ldb/default.nix b/pkgs/development/libraries/ldb/default.nix
index 7ee869b53c3..b29a4790032 100644
--- a/pkgs/development/libraries/ldb/default.nix
+++ b/pkgs/development/libraries/ldb/default.nix
@@ -9,7 +9,7 @@
 , popt
 , libxslt
 , docbook-xsl-nons
-, docbook_xml_dtd_42
+, docbook_xml_dtd_45
 , cmocka
 , wafHook
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     wafHook
     libxslt
     docbook-xsl-nons
-    docbook_xml_dtd_42
+    docbook_xml_dtd_45
   ];

   buildInputs = [
diff --git a/pkgs/development/libraries/ntdb/default.nix b/pkgs/development/libraries/ntdb/default.nix
index de0db887d4b..dae3ba5fcbe 100644
--- a/pkgs/development/libraries/ntdb/default.nix
+++ b/pkgs/development/libraries/ntdb/default.nix
@@ -6,7 +6,7 @@
 , gettext
 , libxslt
 , docbook-xsl-nons
-, docbook_xml_dtd_42
+, docbook_xml_dtd_45
 , wafHook
 }:

@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     gettext
     libxslt
     docbook-xsl-nons
-    docbook_xml_dtd_42
+    docbook_xml_dtd_45
     wafHook
   ];

diff --git a/pkgs/development/libraries/talloc/default.nix b/pkgs/development/libraries/talloc/default.nix
index f464364e8a0..31004f30ef8 100644
--- a/pkgs/development/libraries/talloc/default.nix
+++ b/pkgs/development/libraries/talloc/default.nix
@@ -5,7 +5,7 @@
 , readline
 , libxslt
 , docbook-xsl-nons
-, docbook_xml_dtd_42
+, docbook_xml_dtd_45
 , fixDarwinDylibNames
 , wafHook
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     python
     wafHook
     docbook-xsl-nons
-    docbook_xml_dtd_42
+    docbook_xml_dtd_45
   ];

   buildInputs = [
diff --git a/pkgs/development/libraries/tevent/default.nix b/pkgs/development/libraries/tevent/default.nix
index 66d65e63951..058830bbc4d 100644
--- a/pkgs/development/libraries/tevent/default.nix
+++ b/pkgs/development/libraries/tevent/default.nix
@@ -6,7 +6,7 @@
 , talloc
 , libxslt
 , docbook-xsl-nons
-, docbook_xml_dtd_42
+, docbook_xml_dtd_45
 , which
 , wafHook
 }:
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     python3
     libxslt
     docbook-xsl-nons
-    docbook_xml_dtd_42
+    docbook_xml_dtd_45
     wafHook
   ];

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 1d6951bb8c1..571c3d99654 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -24,6 +24,8 @@
 , libtasn1
 , tdb
 , cmocka
+, talloc
+, tevent

 , enableLDAP ? false, openldap
 , enablePrinting ? false, cups
@@ -86,6 +88,8 @@ stdenv.mkDerivation rec {
     gnutls
     libtasn1
     tdb
+    talloc
+    tevent
   ] ++ optionals stdenv.isLinux [ liburing systemd ]
     ++ optional enableLDAP openldap
     ++ optional (enablePrinting && stdenv.isLinux) cups

```
