From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] termscp: cleanup
Date: Sat, 19 Dec 2026 00:56:38 +0000
Message-ID: <604465.patch.3da234391c6d@nixpkgs.nixlore.dev>
In-Reply-To: <604465@nixpkgs.nixlore.dev>
References: <604465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604465/commits/3da234391c6d51e5a92d883ed1700dffed57c2df
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OPENSSL_NO_VENDOR is already set in cargo-setup-hook.sh.
---
 pkgs/by-name/te/termscp/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/te/termscp/package.nix b/pkgs/by-name/te/termscp/package.nix
index 29405f55d6b2..70326f3f9bc0 100644
--- a/pkgs/by-name/te/termscp/package.nix
+++ b/pkgs/by-name/te/termscp/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenvNoCC,
   aws-lc,
   dbus,
   fetchFromGitHub,
@@ -34,9 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     samba
   ];
 
-  # Needed to get openssl-sys to use pkg-config.
-  env.OPENSSL_NO_VENDOR = 1;
-
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   doInstallCheck = true;
