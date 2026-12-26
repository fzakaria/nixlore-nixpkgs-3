From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/57] sccache: 0.19.0 -> 0.21.0
Date: Sat, 26 Dec 2026 21:42:35 +0000
Message-ID: <607782.patch.f9273e528127@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/f9273e528127274c1bd7365cf55402fd32165932
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit d2693f7cc408110486a40226cfbeedfe948fcc51)
---
 pkgs/by-name/sc/sccache/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index 7ddd09c82d7a..efa286abee44 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  aws-lc,
   pkg-config,
   openssl,
   zstd,
@@ -9,17 +10,17 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
-  version = "0.19.0";
+  version = "0.21.0";
   pname = "sccache";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "sccache";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-iq9/SOS13z8hyt4x03azms+J19jtfYEr7ly4VIENi9s=";
+    sha256 = "sha256-WkR7oVSVpr2RAiRULr0EEHZwb4zuZEvNVJthgxThmoI=";
   };
 
-  cargoHash = "sha256-V8WH8QFBpOOP3QV/B+mvqBuSt12VD4sB89gJw86igAE=";
+  cargoHash = "sha256-sFEYobNmhdfTQt+uXHQQx4RnQmmc0nB2bJToqauV1es=";
 
   buildFeatures = lib.optionals distributed [
     "dist-client"
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
+    aws-lc
     openssl
     zstd
   ];
