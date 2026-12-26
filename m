From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Minimal: fix static builds
Date: Sat, 26 Dec 2026 20:28:30 +0000
Message-ID: <607757.patch.f39ef197e3ea@nixpkgs.nixlore.dev>
In-Reply-To: <607757@nixpkgs.nixlore.dev>
References: <607757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607757/commits/f39ef197e3eac1ebae7b57c3998d3095345c0000
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip removing tests that static builds don't install and avoid
propagating Bash headers into the minimal Python closure.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/interpreters/python/cpython/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 2fb9abbc269a..ea5770a792ec 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -367,7 +367,8 @@ stdenv.mkDerivation (finalAttrs: {
   inherit nativeBuildInputs;
   buildInputs =
     lib.optionals (!stdenv.hostPlatform.isWindows) [
-      bashNonInteractive # only required for patchShebangs
+      # Only patchShebangs needs Bash. Avoid propagating its headers in pkgsStatic.
+      (if stdenv.hostPlatform.isStatic then lib.getBin bashNonInteractive else bashNonInteractive)
     ]
     ++ buildInputs;
 
@@ -703,7 +704,7 @@ stdenv.mkDerivation (finalAttrs: {
     + optionalString stripTkinter ''
       rm -R $out/lib/python*/tkinter
     ''
-    + optionalString stripTests ''
+    + optionalString (stripTests && !static) ''
       # Strip tests
       rm -R $out/lib/python*/test $out/lib/python*/**/test{,s}
     ''
