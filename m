From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libgnurl: drop
Date: Wed, 30 Dec 2026 18:04:11 +0000
Message-ID: <609516.patch.adc2525a10a8@nixpkgs.nixlore.dev>
In-Reply-To: <609516@nixpkgs.nixlore.dev>
References: <609516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609516/commits/adc2525a10a86eb3de660945f9849666a9e1de11
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/li/libgnurl/package.nix | 67 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 67 deletions(-)
 delete mode 100644 pkgs/by-name/li/libgnurl/package.nix

diff --git a/pkgs/by-name/li/libgnurl/package.nix b/pkgs/by-name/li/libgnurl/package.nix
deleted file mode 100644
index e48762704d64..000000000000
--- a/pkgs/by-name/li/libgnurl/package.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libtool,
-  perl,
-  pkg-config,
-  python3,
-  zlib,
-  gnutls,
-  libidn2,
-  libunistring,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libgnurl";
-  version = "7.72.0";
-
-  src = fetchurl {
-    url = "mirror://gnu/gnunet/gnurl-${finalAttrs.version}.tar.gz";
-    sha256 = "1y4laraq37kw8hc8jlzgcw7y37bfd0n71q0sy3d3z6yg7zh2prxi";
-  };
-
-  nativeBuildInputs = [
-    libtool
-    perl
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    gnutls
-    zlib
-    libidn2
-    libunistring
-  ];
-
-  configureFlags = [
-    "--disable-ntlm-wb"
-    "--without-ca-bundle"
-    "--with-ca-fallback"
-    # below options will cause errors if enabled
-    "--disable-ftp"
-    "--disable-tftp"
-    "--disable-file"
-    "--disable-ldap"
-    "--disable-dict"
-    "--disable-rtsp"
-    "--disable-telnet"
-    "--disable-pop3"
-    "--disable-imap"
-    "--disable-smb"
-    "--disable-smtp"
-    "--disable-gopher"
-    "--without-ssl" # disables only openssl, not ssl in general
-    "--without-libpsl"
-    "--without-librtmp"
-  ];
-
-  meta = {
-    description = "Fork of libcurl used by GNUnet";
-    homepage = "https://gnunet.org/en/gnurl.html";
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.curl;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bbf28a3921dc..9ebbeab4d869 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1558,6 +1558,7 @@ mapAliases {
   libgme = throw "'libgme' has been renamed to/replaced by 'game-music-emu'"; # Converted to throw 2025-10-27
   libgnome-games-support_2_0 = throw "'libgnome-games-support_2_0' has been removed. Upstream has converted this library to a copylib and no more releases will happen"; # Added 2026-03-27
   libgnome-keyring3 = throw "'libgnome-keyring3' has been renamed to/replaced by 'libgnome-keyring'"; # Converted to throw 2025-10-27
+  libgnurl = throw "'libgnurl' has been removed as it is unmaintained upstream. Use 'curl' instead."; # Added 2026-12-30
   libheimdal = throw "'libheimdal' has been renamed to/replaced by 'heimdal'"; # Converted to throw 2025-10-27
   libHX = libhx; # Added 2026-02-08
   libICE = libice; # Added 2026-02-04
