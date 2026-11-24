From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] accountsservice: drop unneeded GCC 14 workarounds
Date: Tue, 24 Nov 2026 16:11:35 +0000
Message-ID: <592634.patch.24830562c1b2@nixpkgs.nixlore.dev>
In-Reply-To: <592634@nixpkgs.nixlore.dev>
References: <592634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592634/commits/24830562c1b2ec7799e57d6422816be99c721c8f
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

accountsservice 26.27.3 builds with GCC 14 without `-Wno-error=deprecated-declarations` and `-Wno-error=implicit-function-declaration`.

Assisted-By: Claude Code Opus 5.5
---
 pkgs/by-name/ac/accountsservice/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/ac/accountsservice/package.nix b/pkgs/by-name/ac/accountsservice/package.nix
index 344c9ecb5707..7cafbeb5cec9 100644
--- a/pkgs/by-name/ac/accountsservice/package.nix
+++ b/pkgs/by-name/ac/accountsservice/package.nix
@@ -83,15 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxcrypt
   ];
 
-  env =
-    lib.optionalAttrs (stdenv.cc.isGNU && (lib.versionAtLeast (lib.getVersion stdenv.cc.cc) "14"))
-      {
-        NIX_CFLAGS_COMPILE = toString [
-          "-Wno-error=deprecated-declarations"
-          "-Wno-error=implicit-function-declaration"
-        ];
-      };
-
   mesonFlags = [
     "-Dadmin_group=wheel"
     "-Dlocalstatedir=/var"
