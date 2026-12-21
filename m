From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] pngnq: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:17 +0000
Message-ID: <605490.patch.55a1aefc944e@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/55a1aefc944ee0fb29d71ce0dd1e01b3ed059a3c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pn/pngnq/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pn/pngnq/package.nix b/pkgs/by-name/pn/pngnq/package.nix
index 31f84b116df1..a9f6d5801af9 100644
--- a/pkgs/by-name/pn/pngnq/package.nix
+++ b/pkgs/by-name/pn/pngnq/package.nix
@@ -20,10 +20,17 @@ stdenv.mkDerivation (finalAttrs: {
     ./missing-includes.patch
   ];
 
+  postPatch = ''
+    substituteInPlace src/Makefile.in \
+      --replace-fail "libpng-config" "${lib.getExe' (lib.getDev libpng) "libpng-config"}"
+  '';
+
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=incompatible-pointer-types"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libpng
