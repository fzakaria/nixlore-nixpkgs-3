From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libical:_3.0.4_=E2=86=92_3.0.5?=
Date: Wed, 21 Aug 2019 15:10:13 +0000
Message-ID: <67204.c523500677@nixpkgs.nixlore.dev>
In-Reply-To: <67204@nixpkgs.nixlore.dev>
References: <67204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67204#issuecomment-523500677
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built the following packages:

* obexd
* evolution-data-server
* bluez
* pantheon.wingpanel-indicator-datetime
* xfce4-14.orage

The following packages fail independently:

* gnokii

I did no build the following packages due to the hard dependency on webkitgtk:
* gnome3.evolution

I applied the following patch to circumvent the need to rebuild webkitgtk (webkitgtk → gst-plugins-bad → bluez → libical):

```patch
--- a/pkgs/desktops/gnome-3/core/evolution-data-server/default.nix
+++ b/pkgs/desktops/gnome-3/core/evolution-data-server/default.nix
@@ -32,15 +32,17 @@
     cmake ninja pkgconfig intltool python3 gperf wrapGAppsHook gobject-introspection vala
   ];
   buildInputs = [
-    glib libsoup libxml2 gtk3 gnome-online-accounts
+    glib libsoup libxml2 gtk3
     gcr p11-kit libgweather libgdata libaccounts-glib json-glib
-    icu sqlite kerberos openldap webkitgtk glib-networking
+    icu sqlite kerberos openldap glib-networking
     libcanberra-gtk3 pcre
   ];
 
   propagatedBuildInputs = [ libsecret nss nspr libical db libsoup ];
 
   cmakeFlags = [
+    "-DENABLE_OAUTH2=OFF"
+    "-DENABLE_GOA=OFF"
     "-DENABLE_UOA=OFF"
     "-DENABLE_VALA_BINDINGS=ON"
     "-DENABLE_INTROSPECTION=ON"
--- a/pkgs/development/libraries/libgdata/default.nix
+++ b/pkgs/development/libraries/libgdata/default.nix
@@ -70,12 +70,12 @@
   ];
 
   propagatedBuildInputs = [
-    gnome3.gnome-online-accounts
     json-glib
   ];
 
   mesonFlags = [
     "-Dgtk_doc=false"
+    "-Dgoa=disabled"
     "-Dinstalled_test_bindir=${placeholder ''installedTests''}/libexec"
     "-Dinstalled_test_datadir=${placeholder ''installedTests''}/share"
     "-Dinstalled_tests=true"
```
