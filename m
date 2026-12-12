From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] s2n-tls: build against aws-lc
Date: Sat, 12 Dec 2026 15:19:26 +0000
Message-ID: <601400.patch.3356ce65b594@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/3356ce65b594f281719577b902ea0ad9f5275e2a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151926.gY4-rAgagF1Os4KCZiQGn3wtqA5fmNShxsRkjy8yEm0@z>

s2n-tls bundles a Findcrypto.cmake module, which only builds against a
system AWS-LC when `S2N_AWSLC_DIST_PKG` is set in the downstream build.

Our AWS-LC package already ships proper cmake files, so that is not needed.
We instead patch `s2n-config.cmake` to always look up AWS-LC in config mode.
This makes it always use the cmake module from our AWS-LC package
instead of the one from s2n-tls.

s2n-tls only does PQC when linked against aws-lc [1].
It temporarily allows linking openssl 4.0 [2], but
that will be unsupported eventually.

[1] https://github.com/aws/s2n-tls/blob/a57eb3c58afb73ee3d4fda229811f30e8901f183/docs/usage-guide/topics/ch16-post-quantum.md?plain=1#L27
[2] https://github.com/aws/s2n-tls/blob/a57eb3c58afb73ee3d4fda229811f30e8901f183/docs/BUILD.md?plain=1#L148

Co-authored-by: Grimmauld <Grimmauld@grimmauld.de>
---
 pkgs/by-name/s2/s2n-tls/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 4a36940a7f59..9fb360fc06f1 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   ninja,
-  openssl,
+  aws-lc,
   nix,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -30,15 +30,22 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  buildInputs = [ openssl ];
+  propagatedBuildInputs = [ aws-lc ]; # s2n-config has find_dependency(crypto).
 
-  propagatedBuildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
-
-  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" true) ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" stdenv.hostPlatform.hasSharedLibraries)
+    (lib.cmakeBool "S2N_AWSLC_DIST_PKG" true)
+  ];
 
   doCheck = true;
   preCheck = "unset NIX_SSL_CERT_FILE";
 
+  postPatch = ''
+    # Force consumers to look up aws-lc in config mode, lookup would fail otherwise
+    substituteInPlace cmake/s2n-config.cmake \
+      --replace-fail 'find_dependency(crypto)' 'find_dependency(crypto CONFIG)'
+  '';
+
   postInstall = ''
     moveToOutput lib/s2n/cmake "$dev"
 
