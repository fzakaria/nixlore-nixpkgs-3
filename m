From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] gnutls: build with leancrypto for PQC
Date: Sat, 12 Dec 2026 15:20:49 +0000
Message-ID: <601400.patch.abec506bd89b@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/abec506bd89b16803511e38dcd713849cf7c0923
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152049.-5NUpQw0XDqmRhySU068ge_dftZCf7dbjU7BpBAqJXg@z>

---
 pkgs/by-name/gn/gnutls/package.nix     | 4 ++++
 pkgs/by-name/le/leancrypto/package.nix | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index 20b468db82db..3dc147aeb404 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -24,6 +24,8 @@
   libunistring,
   withP11-kit ? !stdenv.hostPlatform.isStatic,
   p11-kit,
+  withLeancrypto ? true,
+  leancrypto,
   # certificate compression - only zlib now, more possible: zstd, brotli
 
   # for passthru.tests
@@ -126,6 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
       "--disable-dependency-tracking"
       "--enable-fast-install"
       (lib.withFeature withP11-kit "p11-kit")
+      (lib.withFeature withLeancrypto "leancrypto")
       (lib.enableFeature cxxBindings "cxx")
       (lib.enableFeature withDane "libdane")
     ]
@@ -162,6 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withP11-kit p11-kit
   ++ lib.optional (tpmSupport && stdenv.hostPlatform.isLinux) trousers
+  ++ lib.optional withLeancrypto leancrypto
   ++ lib.optionals withDane [ unbound ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index 570829a6feda..035184be4a93 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
         publicDomain
         cc0
       ]
-      ++ lib.optional withCertGenerators [
+      ++ lib.optionals withCertGenerators [
         gpl2Only
         unfree
       ];
