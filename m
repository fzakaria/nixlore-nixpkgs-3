From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esdm: switch from botan3 to openssl and remove the crypto options
Date: Tue, 29 Dec 2026 01:28:24 +0000
Message-ID: <608767.patch.49bd8f193c4d@nixpkgs.nixlore.dev>
In-Reply-To: <608767@nixpkgs.nixlore.dev>
References: <608767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608767/commits/49bd8f193c4de05a0d85d7dd217fd396e20b4dd7
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esdm/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/es/esdm/package.nix b/pkgs/by-name/es/esdm/package.nix
index 1aa9271c98b5..1cc6c3cffcb0 100644
--- a/pkgs/by-name/es/esdm/package.nix
+++ b/pkgs/by-name/es/esdm/package.nix
@@ -9,7 +9,6 @@
   ninja,
   libselinux,
   jitterentropy,
-  botan3,
   openssl,
   libkcapi,
 
@@ -22,7 +21,6 @@
   fips140 ? false, # enable FIPS 140 checksum support
   ais2031 ? true, # set the seeding strategy to be compliant with AIS 20/31
   sp80090c ? true, # set compliance with NIST SP800-90C
-  cryptoBackend ? "botan", # set backend for hash and drbg operations
   linuxDevFiles ? true, # enable linux /dev/random and /dev/urandom support
   linuxGetRandom ? true, # enable linux getrandom support
   openSSLRandProvider ? true, # build ESDM provider for OpenSSL 3.x
@@ -64,8 +62,6 @@
   linuxKernelReseedEntropyRate ? 512, # how many bits to account on kernel (re-)seeding
 }:
 
-assert cryptoBackend == "openssl" || cryptoBackend == "botan";
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "esdm";
   version = "1.2.3";
@@ -83,13 +79,13 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  buildInputs =
-    lib.optional (cryptoBackend == "botan") botan3
-    ++ lib.optional (cryptoBackend == "openssl" || openSSLRandProvider) openssl
-    ++ lib.optional selinux libselinux
-    ++ lib.optional esJitterRng jitterentropy
-    ++ lib.optional linuxDevFiles fuse3
-    ++ lib.optional esJitterRngKernel libkcapi;
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optional selinux libselinux
+  ++ lib.optional esJitterRng jitterentropy
+  ++ lib.optional linuxDevFiles fuse3
+  ++ lib.optional esJitterRngKernel libkcapi;
 
   propagatedBuildInputs = [ protobufc ];
 
@@ -101,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "node" true) # multiple DRNGs
     (lib.mesonEnable "systemd" true) # systemd notify and socket support
     (lib.mesonOption "threading_max_worker_threads" (toString maxThreads))
-    (lib.mesonOption "crypto_backend" cryptoBackend)
+    (lib.mesonOption "crypto_backend" "openssl")
     (lib.mesonEnable "linux-devfiles" linuxDevFiles)
     (lib.mesonEnable "linux-getrandom" linuxGetRandom)
     (lib.mesonEnable "es_jent" esJitterRng)
