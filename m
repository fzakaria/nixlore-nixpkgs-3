From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] aws-c-cal: build against aws-lc
Date: Sat, 12 Dec 2026 15:19:25 +0000
Message-ID: <601400.patch.f10815ecf8e9@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/f10815ecf8e977dfd6b9fb00b7a0233ae6f2e0d7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151925.5fZM0Coo0Th1KE5B8uSW6JUcgRE-zNU1xTMmo6KZ5b0@z>

aws-c-cal bundles a Findcrypto.cmake module, which fails to find our
system build of AWS-LC.

Our AWS-LC package already ships proper cmake files.
We instead patch `aws-c-cal-config.cmake` to always look up AWS-LC in config mode.
This makes it always use the cmake module from our AWS-LC package
instead of the bundled one.
---
 pkgs/by-name/aw/aws-c-cal/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-cal/package.nix b/pkgs/by-name/aw/aws-c-cal/package.nix
index 0668cd07a02a..db6f893c603a 100644
--- a/pkgs/by-name/aw/aws-c-cal/package.nix
+++ b/pkgs/by-name/aw/aws-c-cal/package.nix
@@ -5,7 +5,7 @@
   cmake,
   aws-c-common,
   nix,
-  openssl,
+  aws-lc,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,17 +22,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [
-    aws-c-common
-    openssl
-  ];
+  buildInputs = [ aws-c-common ];
+
+  propagatedBuildInputs = [ aws-lc ]; # aws-c-cal-config has find_dependency(crypto).
 
   strictDeps = true;
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" stdenv.hostPlatform.hasSharedLibraries)
   ];
 
+  postPatch = ''
+    # Force consumers to look up aws-lc in config mode, lookup would fail otherwise
+    substituteInPlace cmake/aws-c-cal-config.cmake \
+      --replace-fail 'find_dependency(crypto)' 'find_dependency(crypto CONFIG)'
+  '';
+
   passthru.tests = {
     inherit nix;
   };
