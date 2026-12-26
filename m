From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/57] sccache: add versionCheckHook
Date: Sat, 26 Dec 2026 21:42:38 +0000
Message-ID: <607782.patch.c22b172b7e68@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/c22b172b7e689b76236164db38bb0f938bd862d6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 33bf963c016b444ee41bba0eea6427cec3334b55)
---
 pkgs/by-name/sc/sccache/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index 366d0f5e9130..f5d2e56eb515 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   openssl,
   zstd,
+  versionCheckHook,
   distributed ? false,
 }:
 
@@ -42,6 +43,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # pure environment, see https://github.com/mozilla/sccache/issues/460
   doCheck = false;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Ccache with Cloud Storage";
     mainProgram = "sccache";
