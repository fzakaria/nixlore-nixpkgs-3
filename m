From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pounce: add correct openssl binary path
Date: Tue, 29 Dec 2026 12:05:25 +0000
Message-ID: <608903.patch.ba3b5677e094@nixpkgs.nixlore.dev>
In-Reply-To: <608903@nixpkgs.nixlore.dev>
References: <608903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608903/commits/ba3b5677e0948c3edf872e96fc3bf5947d1947e5
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229120525.3vyCjaqKUyZiueEG65PXcjqVHr6mB08LzOm00yQqoCM@z>

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/po/pounce/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/po/pounce/package.nix b/pkgs/by-name/po/pounce/package.nix
index 71709003900e..a75a20d04953 100644
--- a/pkgs/by-name/po/pounce/package.nix
+++ b/pkgs/by-name/po/pounce/package.nix
@@ -25,6 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
+  # instead of using pkg-config to discover openssl, we need to force it to use openssl.bin, and not openssl.lib
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail \
+        "defvar OPENSSL_BIN openssl exec_prefix /bin/openssl" \
+        "defstr OPENSSL_BIN ${lib.getExe openssl}"
+  '';
+
   buildFlags = [ "all" ];
 
   makeFlags = [
@@ -36,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple multi-client TLS-only IRC bouncer";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
+    mainProgram = "pounce";
     maintainers = with lib.maintainers; [ edef ];
   };
 })
