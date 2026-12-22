From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hello: drop obsolete Cygwin patch
Date: Tue, 22 Dec 2026 00:11:28 +0000
Message-ID: <605777.patch.ded6a00d3c25@nixpkgs.nixlore.dev>
In-Reply-To: <605777@nixpkgs.nixlore.dev>
References: <605777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605777/commits/ded6a00d3c2550d177c23220c1733ab8780fc34b
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222001128.iEHvK9G_mm2wLLYtNHPUZci236xUirdDRwYNmsNVrOk@z>

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/he/hello/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 6bc565738500..277794e3c3fd 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -7,7 +7,6 @@
   versionCheckHook,
   hello,
   gettext,
-  gnulib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,8 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-DV9gFUOC/uELEUocNOeF2LH0kgc64tOm97FHaHs2aqA=";
   };
 
-  patches = lib.optional stdenv.hostPlatform.isCygwin gnulib.patches.memcpy-fix-backport-250512;
-
   # The GNU Hello `configure` script detects how to link libiconv but fails to actually make use of that.
   # Unfortunately, this cannot be a patch to `Makefile.am` because `autoreconfHook` causes a gettext
   # infrastructure mismatch error when trying to build `hello`.
