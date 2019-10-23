From: "Martin Puppe" <dev@mpuppe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] owncloud-client: integrate with GNOME keyring
Date: Wed, 23 Oct 2019 23:26:26 +0000
Message-ID: <71874.patch.33bfba63db73@nixpkgs.nixlore.dev>
In-Reply-To: <71874@nixpkgs.nixlore.dev>
References: <71874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71874/commits/33bfba63db73f3dbf34b30119d421ff046f93e37
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change enables integration with the GNOME keyring. See commit
c6913213ebe7f584e7398e0f245905e00a1c1e41 [^1] and the current derivation
of nextcloud-client [^2] for comparison.

[^1]: https://github.com/puppe/nixpkgs/commit/c6913213ebe7f584e7398e0f245905e00a1c1e41
[^2]: https://github.com/NixOS/nixpkgs/blob/8825940cec53cdd300186110acb6a51895ecd4f9/pkgs/applications/networking/nextcloud-client/default.nix
---
 .../networking/owncloud-client/default.nix         | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
index c674956066ac..8e3fd7247299 100644
--- a/pkgs/applications/networking/owncloud-client/default.nix
+++ b/pkgs/applications/networking/owncloud-client/default.nix
@@ -1,4 +1,10 @@
-{ stdenv, fetchurl, mkDerivation, cmake, pkgconfig, qtbase, qtwebkit, qtkeychain, sqlite }:
+{ stdenv, fetchurl, mkDerivation, cmake, libsecret, pkgconfig, qtbase, qtwebkit, qtkeychain, sqlite }:
+
+let
+  qtkeychainWithLibsecret = qtkeychain.override {
+    withLibsecret = true;
+  };
+in
 
 mkDerivation rec {
   pname = "owncloud-client";
@@ -10,7 +16,11 @@ mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig cmake ];
-  buildInputs = [ qtbase qtwebkit qtkeychain sqlite ];
+  buildInputs = [ qtbase qtwebkit qtkeychainWithLibsecret sqlite ];
+
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ libsecret ]}"
+  ];
 
   cmakeFlags = [
     "-UCMAKE_INSTALL_LIBDIR"
