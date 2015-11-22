From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: adopt mozilla's SSL configuration recommendation
Date: Sun, 22 Nov 2015 11:11:40 +0000
Message-ID: <10231.c158747297@nixpkgs.nixlore.dev>
In-Reply-To: <10231@nixpkgs.nixlore.dev>
References: <10231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10231#issuecomment-158747297
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a little bit more of research, I think there is still a lot to learn.

## First I looked at what other distributions do.

### Ubuntu

Precise maintains a set of 107 patches against openssl 1.0.1. One of them disables the EXPORT ciphers in the DEFAULT ciphers list.
On Xenial, they are down to 20 patches against openssl 1.0.2d and don't touch the DEFAULT ciphers list. 

source: the `*debian.tar.xz` over http://packages.ubuntu.com/xenial/openssl and then look into the archive's `debian/patches` folder.

### Gentoo

1.0.2d is the default and has 9 patches. No touching of the DEFAULT ciphers list, most of them are just for the build.

source: https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-libs/openssl/

### Arch

1.0.2d with 2 build patches.

source: https://projects.archlinux.org/svntogit/packages.git/tree/trunk?h=packages/openssl

### NixOS

Unstable currently uses openssl-1.0.1p as the default and also provides openssl-1.0.2d. I don't know why the latter is not selected as the default. There are two patches: one for Darwin and one for Cygwin support.

### Conclusion

We should probably upgrade the default and not patch the default ciphers list. It's entirely possible that some of those ciphers are still useful in other contexts than HTTPS.

## What libssl-compatible libraries do

### OpenSSL

NixOS's OpenSSL proposes 81 ciphers by default. The MD5 ciphers have already been removed from the HIGH list.

``` bash
openssl ciphers 'HIGH:!aNULL:!EXP' | tr ':' "\n" | wc -l
# 67
```

### LibreSSL

76 ciphers by default. Both the MD5 and EXP ciphers have been removed from the HIGH list so apache could be just configured with 'HIGH:!aNULL'.

``` bash
openssl ciphers 'HIGH:!aNULL' | tr ':' "\n" | wc -l
# 66
```

Here is the diff in the HIGH list compared to OpenSSL:

``` diff
diff -u openssl-ciphers-high libressl-ciphers-high                     ✔ ~
--- openssl-ciphers-high    2015-11-22 10:11:16.000000000 +0000
+++ libressl-ciphers-high   2015-11-22 10:11:00.000000000 +0000
@@ -5,7 +5,9 @@
 AES256-SHA
 AES256-SHA256
 CAMELLIA128-SHA
+CAMELLIA128-SHA256
 CAMELLIA256-SHA
+CAMELLIA256-SHA256
 DES-CBC3-SHA
 DHE-DSS-AES128-GCM-SHA256
 DHE-DSS-AES128-SHA
@@ -14,7 +16,9 @@
 DHE-DSS-AES256-SHA
 DHE-DSS-AES256-SHA256
 DHE-DSS-CAMELLIA128-SHA
+DHE-DSS-CAMELLIA128-SHA256
 DHE-DSS-CAMELLIA256-SHA
+DHE-DSS-CAMELLIA256-SHA256
 DHE-RSA-AES128-GCM-SHA256
 DHE-RSA-AES128-SHA
 DHE-RSA-AES128-SHA256
@@ -22,7 +26,10 @@
 DHE-RSA-AES256-SHA
 DHE-RSA-AES256-SHA256
 DHE-RSA-CAMELLIA128-SHA
+DHE-RSA-CAMELLIA128-SHA256
 DHE-RSA-CAMELLIA256-SHA
+DHE-RSA-CAMELLIA256-SHA256
+DHE-RSA-CHACHA20-POLY1305
 ECDH-ECDSA-AES128-GCM-SHA256
 ECDH-ECDSA-AES128-SHA
 ECDH-ECDSA-AES128-SHA256
@@ -43,6 +50,7 @@
 ECDHE-ECDSA-AES256-GCM-SHA384
 ECDHE-ECDSA-AES256-SHA
 ECDHE-ECDSA-AES256-SHA384
+ECDHE-ECDSA-CHACHA20-POLY1305
 ECDHE-ECDSA-DES-CBC3-SHA
 ECDHE-RSA-AES128-GCM-SHA256
 ECDHE-RSA-AES128-SHA
@@ -50,18 +58,9 @@
 ECDHE-RSA-AES256-GCM-SHA384
 ECDHE-RSA-AES256-SHA
 ECDHE-RSA-AES256-SHA384
+ECDHE-RSA-CHACHA20-POLY1305
 ECDHE-RSA-DES-CBC3-SHA
 EDH-DSS-DES-CBC3-SHA
 EDH-RSA-DES-CBC3-SHA
-PSK-3DES-EDE-CBC-SHA
-PSK-AES128-CBC-SHA
-PSK-AES256-CBC-SHA
-SRP-3DES-EDE-CBC-SHA
-SRP-AES-128-CBC-SHA
-SRP-AES-256-CBC-SHA
-SRP-DSS-3DES-EDE-CBC-SHA
-SRP-DSS-AES-128-CBC-SHA
-SRP-DSS-AES-256-CBC-SHA
-SRP-RSA-3DES-EDE-CBC-SHA
-SRP-RSA-AES-128-CBC-SHA
-SRP-RSA-AES-256-CBC-SHA
+GOST2001-GOST89-GOST89
+GOST2012256-GOST89-GOST89
```

### Conclusion

That's not enough information but libressl might be a good replacement for OpenSSL. Their security track-record so far has been pretty good as well.

We might want to add an indirection in the top-level packages where `libssl = openssl` for now, which would make the swap easier.

I also tried this little change and the bootstrap and compilation of apache2 went fine:

``` diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ff6c2..d197ba3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7936,17 +7936,13 @@ let
     ffmpeg = ffmpeg_0;
   };

-  libressl = callPackage ../development/libraries/libressl { };
+  libressl = callPackage ../development/libraries/libressl {
+    fetchurl = fetchurlBoot;
+  };

   boringssl = callPackage ../development/libraries/boringssl { };

-  openssl = callPackage ../development/libraries/openssl {
-    fetchurl = fetchurlBoot;
-    cryptodevHeaders = linuxPackages.cryptodev.override {
-      fetchurl = fetchurlBoot;
-      onlyHeaders = true;
-    };
-  };
+  openssl = libressl;

   openssl_1_0_2 = callPackage ../development/libraries/openssl/1.0.2.x.nix {
     fetchurl = fetchurlBoot;
```
