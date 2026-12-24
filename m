From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] bcachefs-tools: don't set CARGO_TARGET_*_LINKER
Date: Thu, 24 Dec 2026 09:41:03 +0000
Message-ID: <606832.patch.e0761b56134b@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/e0761b56134b1a27af60908efb39419aaf1e46ce
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoSetupHook already sets this in .cargo/config.toml.

(cherry picked from commit 6deb829e00622633aa0f41a5aaf945b6f0d778ad)
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 4b520a915950..edc08c337857 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -92,7 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
-    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" = "${stdenv.cc.targetPrefix}cc";
   }
   // lib.optionalAttrs systemdSupport {
     SYSTEMD_ASK_PASSWORD = lib.getExe' systemd "systemd-ask-password";
