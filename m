From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] cert-x-gen: drop RUST_LOG workaround
Date: Tue, 22 Dec 2026 11:38:09 +0000
Message-ID: <605959.patch.217e36cf080e@nixpkgs.nixlore.dev>
In-Reply-To: <605959@nixpkgs.nixlore.dev>
References: <605959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605959/commits/217e36cf080e996a208446ac002f0945afd16b6f
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildRustPackage no longer exports an empty RUST_LOG.
---
 pkgs/by-name/ce/cert-x-gen/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ce/cert-x-gen/package.nix b/pkgs/by-name/ce/cert-x-gen/package.nix
index a5c9e6638526..c1889d630a59 100644
--- a/pkgs/by-name/ce/cert-x-gen/package.nix
+++ b/pkgs/by-name/ce/cert-x-gen/package.nix
@@ -59,8 +59,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   preCheck = ''
     export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
-    # an empty RUST_LOG from the build hooks disables the verbosity flags
-    unset RUST_LOG
   '';
 
   nativeInstallCheckInputs = [
