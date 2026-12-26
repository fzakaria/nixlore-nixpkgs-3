From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/57] sccache: add updateScript
Date: Sat, 26 Dec 2026 21:42:39 +0000
Message-ID: <607782.patch.7e446b892286@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/7e446b89228656c2c518e6938552873657ada352
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 9d7af1c3a89abe900d9480b4b544a2f204aa36c2)
---
 pkgs/by-name/sc/sccache/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index f5d2e56eb515..695a4bdca28c 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -7,6 +7,7 @@
   openssl,
   zstd,
   versionCheckHook,
+  nix-update-script,
   distributed ? false,
 }:
 
@@ -46,6 +47,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Ccache with Cloud Storage";
     mainProgram = "sccache";
