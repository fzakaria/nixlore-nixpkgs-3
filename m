From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] {lib,}filezilla: nettle -> nettle_4
Date: Sat, 12 Dec 2026 15:19:59 +0000
Message-ID: <601400.patch.a4b2a9335384@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/a4b2a933538454a763a28268ed1cb70feb558bed
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151959.I2ZGDTOMoGS632nLlUGdZyUoB733zAdlBF6sQWjjPao@z>

---
 pkgs/by-name/fi/filezilla/package.nix    | 4 ++--
 pkgs/by-name/li/libfilezilla/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
index f3d9d3db1502..445cb8af9ab5 100644
--- a/pkgs/by-name/fi/filezilla/package.nix
+++ b/pkgs/by-name/fi/filezilla/package.nix
@@ -12,7 +12,7 @@
   libfilezilla,
   libidn,
   makeBinaryWrapper,
-  nettle,
+  nettle_4,
   pkg-config,
   pugixml,
   sqlite,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnutls
     libfilezilla
     libidn
-    nettle
+    nettle_4
     pugixml
     sqlite
     tinyxml
diff --git a/pkgs/by-name/li/libfilezilla/package.nix b/pkgs/by-name/li/libfilezilla/package.nix
index 6bc3a438abef..d3f279994a37 100644
--- a/pkgs/by-name/li/libfilezilla/package.nix
+++ b/pkgs/by-name/li/libfilezilla/package.nix
@@ -7,7 +7,7 @@
   directoryListingUpdater,
   gettext,
   gnutls,
-  nettle,
+  nettle_4,
   pkg-config,
   libiconv,
   libxcrypt,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gettext
     gnutls
-    nettle
+    nettle_4
     libxcrypt
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
