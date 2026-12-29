From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glib-networking: enable tests and drop gnutls patch
Date: Tue, 29 Dec 2026 16:47:37 +0000
Message-ID: <609005.patch.fe75226fed33@nixpkgs.nixlore.dev>
In-Reply-To: <609005@nixpkgs.nixlore.dev>
References: <609005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609005/commits/fe75226fed33ac386b160219ded40747d7d2ff3a
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gl/glib-networking/disable-pkcs11-tests.patch   | 13 -------------
 pkgs/by-name/gl/glib-networking/package.nix         |  8 +-------
 2 files changed, 1 insertion(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/gl/glib-networking/disable-pkcs11-tests.patch

diff --git a/pkgs/by-name/gl/glib-networking/disable-pkcs11-tests.patch b/pkgs/by-name/gl/glib-networking/disable-pkcs11-tests.patch
deleted file mode 100644
index 43a37878b56c..000000000000
--- a/pkgs/by-name/gl/glib-networking/disable-pkcs11-tests.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/meson.build b/meson.build
-index 0b3b8c0..7f6ce09 100644
---- a/meson.build
-+++ b/meson.build
-@@ -86,7 +86,7 @@ if gnutls_dep.found()
-   backends += ['gnutls']
-   # test-specific, maybe move to tls/tests
-   if cc.has_function('gnutls_pkcs11_init', prefix: '#include <gnutls/pkcs11.h>', dependencies: gnutls_dep)
--    config_h.set10('HAVE_GNUTLS_PKCS11', true)
-+    config_h.set10('HAVE_GNUTLS_PKCS11', false)
-   endif
- endif
- 
diff --git a/pkgs/by-name/gl/glib-networking/package.nix b/pkgs/by-name/gl/glib-networking/package.nix
index a697bb35f121..eda489ce034f 100644
--- a/pkgs/by-name/gl/glib-networking/package.nix
+++ b/pkgs/by-name/gl/glib-networking/package.nix
@@ -37,12 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     })
 
     ./installed-tests-path.patch
-
-    # pkcs11 tests provide a relative path that gnutls of course isn't able to
-    # load, resulting in test failures
-    # https://gitlab.gnome.org/GNOME/glib-networking/-/blob/2.78.1/tls/tests/certificate.c#L926
-    # https://gitlab.gnome.org/GNOME/glib-networking/-/blob/2.78.1/tls/tests/connection.c#L3380
-    ./disable-pkcs11-tests.patch
   ];
 
   strictDeps = true;
@@ -64,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     bash # installed-tests shebangs
   ];
 
-  doCheck = true; # tests need to access the certificates (among other things)
+  doCheck = true;
 
   mesonFlags = [
     "-Dinstalled_tests=true"
