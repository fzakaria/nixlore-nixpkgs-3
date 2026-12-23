From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gjs: patch shebangs in installedTests
Date: Wed, 23 Dec 2026 10:19:46 +0000
Message-ID: <606341.patch.d602c5f11864@nixpkgs.nixlore.dev>
In-Reply-To: <606341@nixpkgs.nixlore.dev>
References: <606341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606341/commits/d602c5f11864f0cf9cb268f1352ec432cd8c2712
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gj/gjs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index c072bce278b0..b83413308171 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -12,6 +12,7 @@
   gobject-introspection,
   spidermonkey_140,
   pango,
+  bashNonInteractive,
   cairo,
   readline,
   libsysprof-capture,
@@ -89,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # for scripts in installedTests
     cairo
     readline
     libsysprof-capture
