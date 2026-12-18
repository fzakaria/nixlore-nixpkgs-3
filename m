From: "Dmitry Shchegolev" <shchegolevdmitry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sssd: enable GDM PAM extensions support
Date: Fri, 18 Dec 2026 12:43:08 +0000
Message-ID: <604197.patch.5dd407238675@nixpkgs.nixlore.dev>
In-Reply-To: <604197@nixpkgs.nixlore.dev>
References: <604197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604197/commits/5dd407238675f93ff61918835fdb11d85ccd7234
X-GitHub-Login: DmitryShchegolev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add gdm to buildInputs and expose its headers via NIX_CFLAGS_COMPILE so configure detects both gdm-pam-extensions and gdm/gdm-custom-json-pam-extension.h (HAVE_GDM_CUSTOM_JSON_PAM_EXTENSION). Without this, pam_sss.so compiles auth_selection_conversation_gdm() as an ENOTSUP stub and GDM switchable authentication (gdm-switchable-auth with pam_json_services) cannot perform the custom JSON auth-mechanisms dialog.
---
 pkgs/by-name/ss/sssd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
index 2946772f76cf..df9d296b3356 100644
--- a/pkgs/by-name/ss/sssd/package.nix
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -33,6 +33,7 @@
   libcap,
   cifs-utils,
   glib,
+  gdm,
   keyutils,
   dbus,
   fakeroot,
@@ -100,6 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     NSUPDATE = lib.getExe' dnsutils "nsupdate";
     XMLLINT = lib.getExe' libxml2 "xmllint";
     XSLTPROC = lib.getExe' libxslt "xsltproc";
+    NIX_CFLAGS_COMPILE = "-I${lib.getDev gdm}/include";
   };
 
   preConfigure = ''
@@ -174,6 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     libkrb5
     cifs-utils
     glib
+    gdm
     keyutils
     dbus
     fakeroot
