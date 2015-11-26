From: "Matthias C. M. Troffaes" <matthias.troffaes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootstrap: enable https for the bootstrap version of curl
Date: Thu, 26 Nov 2015 17:01:29 +0000
Message-ID: <11287.patch.1b4d5e7e108e@nixpkgs.nixlore.dev>
In-Reply-To: <11287@nixpkgs.nixlore.dev>
References: <11287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11287/commits/1b4d5e7e108e002df1569f39747d06a05bd0aa9a
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix    | 22 ++++++++++++++++---
 .../linux/scripts/unpack-bootstrap-tools.sh   | 12 ++++++++--
 2 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 7f7f4c6a2bd1..8e99cf0503fa 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -10,12 +10,27 @@ rec {
     aclSupport = false;
   });
 
-  curlMinimal = curl.override {
+  # We use wolfssl rather than openssl as it is much smaller and does
+  # not bring in any extra dependencies, but we must enable extra
+  # features of wolfssl that are required by curl.
+  wolfsslExtra = wolfssl.overrideDerivation (oldAttrs: {
+    configureFlags = [
+      "--enable-sslv3" # wolfSSLv3_client_method
+      "--enable-sep"  # wolfSSL_get_peer_certificate wolfSSL_X509_get_der
+    ];
+  });
+
+  # Minimal version of curl, with https support via wolfssl.
+  curlMinimal = (curl.override {
     http2Support = false;
     zlibSupport = false;
     sslSupport = false;
     scpSupport = false;
-  };
+  }).overrideDerivation (oldAttrs: {
+    configureFlags = oldAttrs.configureFlags ++ [
+      "--with-cyassl=${wolfsslExtra}"
+    ];
+  });
 
   busyboxMinimal = busybox.override {
     useMusl = true;
@@ -85,9 +100,10 @@ rec {
         cp -d ${patch}/bin/* $out/bin
         cp ${patchelf}/bin/* $out/bin
         cp ${curlMinimal}/bin/curl $out/bin
-        cp -d ${curlMinimal}/lib/libcurl* $out/lib
+        cp -d ${curlMinimal}/lib/libcurl.so* $out/lib
 
         cp -d ${gnugrep.pcre}/lib/libpcre*.so* $out/lib # needed by grep
+        cp -d ${wolfsslExtra}/lib/libwolfssl.so* $out/lib # needed by curl
 
         # Copy what we need of GCC.
         cp -d ${gcc.cc}/bin/gcc $out/bin
diff --git a/pkgs/stdenv/linux/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/scripts/unpack-bootstrap-tools.sh
index efec363c5c79..8908d953f1c7 100644
--- a/pkgs/stdenv/linux/scripts/unpack-bootstrap-tools.sh
+++ b/pkgs/stdenv/linux/scripts/unpack-bootstrap-tools.sh
@@ -18,6 +18,7 @@ fi
 # use a copy of patchelf.
 LD_LIBRARY_PATH=$out/lib $LD_BINARY $out/bin/cp $out/bin/patchelf .
 
+# Patch elf executables.
 for i in $out/bin/* $out/libexec/gcc/*/*/*; do
     if [ -L "$i" ]; then continue; fi
     if [ -z "${i##*/liblto*}" ]; then continue; fi
@@ -26,13 +27,20 @@ for i in $out/bin/* $out/libexec/gcc/*/*/*; do
         $out/bin/patchelf --set-interpreter $LD_BINARY --set-rpath $out/lib --force-rpath "$i"
 done
 
-for i in $out/lib/librt-*.so $out/lib/libpcre*; do
+# Patch elf shared libraries.
+for i in $out/lib/librt-*.so $out/lib/libpcre* $out/lib/libcurl.so* $out/lib/libwolfssl.so*; do
+    # the next line ensures that the file $i actually exists
+    # so the script keeps working on both old and new packages
+    # in case the new package adds new libraries
+    # (the old bootstrap is used to create the new bootstrap!)
+    if [ ! -f "$i" ]; then continue; fi
+    # skip symbolic links
     if [ -L "$i" ]; then continue; fi
     echo patching "$i"
     $out/bin/patchelf --set-rpath $out/lib --force-rpath "$i"
 done
 
-# Fix the libc linker script.
+# Fix linker scripts.
 export PATH=$out/bin
 cat $out/lib/libc.so | sed "s|/nix/store/e*-[^/]*/|$out/|g" > $out/lib/libc.so.tmp
 mv $out/lib/libc.so.tmp $out/lib/libc.so
