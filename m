From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obexd: drop
Date: Wed, 23 Dec 2026 11:22:08 +0000
Message-ID: <606360.patch.d47e7c1133dc@nixpkgs.nixlore.dev>
In-Reply-To: <606360@nixpkgs.nixlore.dev>
References: <606360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606360/commits/d47e7c1133dccb8a284e0dbe6e49c146a61f4b7a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obexd/package.nix | 37 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/ob/obexd/package.nix

diff --git a/pkgs/by-name/ob/obexd/package.nix b/pkgs/by-name/ob/obexd/package.nix
deleted file mode 100644
index 98b6cd9e8ace..000000000000
--- a/pkgs/by-name/ob/obexd/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  glib,
-  dbus,
-  openobex,
-  bluez,
-  libical,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obexd";
-  version = "0.48";
-
-  src = fetchurl {
-    url = "mirror://kernel/linux/bluetooth/obexd-${finalAttrs.version}.tar.bz2";
-    sha256 = "1i20dnibvnq9lnkkhajr5xx3kxlwf9q5c4jm19kyb0q1klzgzlb8";
-  };
-
-  buildInputs = [
-    glib
-    dbus
-    openobex
-    bluez
-    libical
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  meta = {
-    homepage = "https://bluez.github.io/";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8a448c55f878..38d5e975eace 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2135,6 +2135,7 @@ mapAliases {
   oam-tools = throw "'oam-tools' has been become part of amass"; # Added 2025-12-21
   oathToolkit = throw "'oathToolkit' has been renamed to/replaced by 'oath-toolkit'"; # Converted to throw 2025-10-27
   obb = throw "obb has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
+  obexd = throw "'obexd' has been removed because it is unmaintained and now part of bluez"; # Added 2026-12-23
   obexfs = throw "'obexfs'  has been removed as it was unmaintained upstream"; # Added 2026-05-31
   obliv-c = throw "obliv-c has been removed from Nixpkgs, as it has been unmaintained upstream for 4 years and does not build with supported GCC versions"; # Added 2025-08-18
   ocis = throw "'ocis' has been removed because the package was lagging three major versions behind upstream"; # added 2026-08-02
