From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnurl: drop
Date: Wed, 30 Dec 2026 18:25:23 +0000
Message-ID: <609516.c8230539952@nixpkgs.nixlore.dev>
In-Reply-To: <609516@nixpkgs.nixlore.dev>
References: <609516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609516#issuecomment-8230539952
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `npb` result for [#609516](https://github.com/NixOS/nixpkgs/pull/609516)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52809533450/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 4c473164aee19809806d2a843ad07301b293ff97 → 4c473164aee19809806d2a843ad07301b293ff97\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 4c473164aee19809806d2a843ad07301b293ff97 --head 4c473164aee19809806d2a843ad07301b293ff97 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/gn/gnunet/package.nix b/pkgs/by-name/gn/gnunet/package.nix
index e7242dc08443c288ec23b49b7caa3c22ed4a8122..69effa9a3c7c5dccf7327e768e223f0dbd672940 100644
--- a/pkgs/by-name/gn/gnunet/package.nix
+++ b/pkgs/by-name/gn/gnunet/package.nix
@@ -20,7 +20,6 @@
   jansson,
   libextractor,
   libgcrypt,
-  libgnurl,
   libidn,
   libmicrohttpd,
   libogg,
@@ -65,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     jansson
     libextractor
     libgcrypt
-    libgnurl
     libidn
     libmicrohttpd
     libogg
diff --git a/pkgs/by-name/li/libgnurl/package.nix b/pkgs/by-name/li/libgnurl/package.nix
deleted file mode 100644
index e48762704d64425de8db001bdb74d27df6d41b9c..0000000000000000000000000000000000000000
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
diff --git a/pkgs/by-name/ta/taler-challenger/package.nix b/pkgs/by-name/ta/taler-challenger/package.nix
index e81718ef4fb6b1116cdf21af5d1082fa5ec3f558..a49465189fa4e31df7b66d2d065dd867b4f699f0 100644
--- a/pkgs/by-name/ta/taler-challenger/package.nix
+++ b/pkgs/by-name/ta/taler-challenger/package.nix
@@ -9,7 +9,6 @@
   curl,
   gnunet,
   jansson,
-  libgnurl,
   libmicrohttpd,
   libsodium,
   libtool,
@@ -57,7 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     gnunet
     jansson
     libgcrypt
-    libgnurl
     libmicrohttpd
     libpq
     libsodium
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ec901d0d0176b6c23add2faa69e81c73e0935226..c549404b617138f0580ef4cc9b6c006daa4f1ef8 100644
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
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

🚫 → ❌ · 2 packages (1 unique)
- `taler-exchange.tests` = `taler-merchant.tests`

❌ → ➖ · 1 package
- `libgnurl`

🚫 → ✅ · 10 packages
- `gnunet-messenger-cli`
- `gnunet`
- `libgnunetchat.tests.pkg-config`
- `libgnunetchat`
- `taler-challenger`
- `taler-exchange`
- `taler-mdb`
- `taler-merchant`
- `taler-sync`
- `taler-twister`

---

---
### `x86_64-linux`

❌ → ➖ · 1 package
- `libgnurl`

🚫 → ✅ · 12 packages (11 unique)
- `gnunet-messenger-cli`
- `gnunet`
- `libgnunetchat.tests.pkg-config`
- `libgnunetchat`
- `taler-challenger`
- `taler-exchange.tests` = `taler-merchant.tests`
- `taler-exchange`
- `taler-mdb`
- `taler-merchant`
- `taler-sync`
- `taler-twister`
