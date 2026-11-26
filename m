From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] dart.flutter-secure-storage-linux: enable strictDeps, enable structuredAttrs
Date: Thu, 26 Nov 2026 14:41:20 +0000
Message-ID: <593662.patch.1986fd13acb2@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/1986fd13acb288c162862603645c116244fd605c
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144120.LUClslII9TIsm2rMbKkOGQvOAu0wJv8Zca0HBqL7PRU@z>

---
 .../flutter-secure-storage-linux/default.nix                  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
index 761a57b3c922..237acac96286 100644
--- a/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation {
     libgpg-error
   ];
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -38,4 +40,6 @@ stdenv.mkDerivation {
 
     runHook postInstall
   '';
+
+  __structuredAttrs = true;
 }
