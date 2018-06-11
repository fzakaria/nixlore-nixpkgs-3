From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsclite: use canonical src url
Date: Mon, 11 Jun 2018 23:08:52 +0000
Message-ID: <41869.patch.ea3df421f009@nixpkgs.nixlore.dev>
In-Reply-To: <41869@nixpkgs.nixlore.dev>
References: <41869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41869/commits/ea3df421f009a3c80b64a6127d9748ac9ca092e8
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out by @ookhoi in https://github.com/NixOS/nixpkgs/pull/41790,
there's a standard upstream URL that we should be using instead of the debian
mirror.

This is a better fix than the initial one merged in c256347ceea6c0434fd755e8c8fb5f6a7df620d6.
---
 pkgs/tools/security/pcsclite/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index 3904a1eaca35..2132a3070c13 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -1,17 +1,14 @@
-{ stdenv, fetchFromGitLab, pkgconfig, udev, dbus_libs, perl, python2
+{ stdenv, fetchurl, pkgconfig, udev, dbus_libs, perl, python2
 , IOKit ? null }:
 
 stdenv.mkDerivation rec {
   name = "pcsclite-${version}";
   version = "1.8.23";
 
-  src = fetchFromGitLab {
-    domain = "salsa.debian.org";
-    owner = "debian";
-    repo = "pcsc-lite";
-    rev = "upstream%2F${version}";
-    sha256 = "09b7a79hjkgiyvhyvwf8gpxaf8b7wd0342hx6zrpd269hhfbjvwy";
-  };
+  src = fetchurl {
+     url = "https://pcsclite.apdu.fr/files/pcsc-lite-${version}.tar.bz2";
+     sha256 = "1jc9ws5ra6v3plwraqixin0w0wfxj64drahrbkyrrwzghqjjc9ss";
+   };
 
   patches = [ ./no-dropdir-literals.patch ];
 
