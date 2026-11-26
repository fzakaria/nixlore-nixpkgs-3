From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] dart.super_native_extensions: enable strictDeps, structuredAttrs
Date: Thu, 26 Nov 2026 14:41:21 +0000
Message-ID: <593662.patch.7d0b9d881021@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/7d0b9d881021ad1d9d055ba61cb993f53f790a78
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144121.LNEHUi9zMVpWtM1y0oaCeGVkc7FxOHQs8Y6Z-rfQdCI@z>

---
 .../super_native_extensions/default.nix                       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
index 37454836f44a..d1fd067aa7e0 100644
--- a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
@@ -77,6 +77,8 @@ stdenv.mkDerivation {
   inherit version src;
   inherit (src) passthru;
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -92,4 +94,6 @@ stdenv.mkDerivation {
 
     runHook postInstall
   '';
+
+  __structuredAttrs = true;
 }
