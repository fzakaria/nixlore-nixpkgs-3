From: =?utf-8?q?Gabriel_Ostroluck=C3=BD?= <gabriel.ostrolucky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inadyn: Fix build with Nettle 4.0
Date: Tue, 29 Dec 2026 09:44:46 +0000
Message-ID: <608860.patch.f4c9d5c328f3@nixpkgs.nixlore.dev>
In-Reply-To: <608860@nixpkgs.nixlore.dev>
References: <608860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608860/commits/f4c9d5c328f38aa8a7f3a876b5ff573a73ca7111
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inadyn/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/in/inadyn/package.nix b/pkgs/by-name/in/inadyn/package.nix
index bb98210c286f..f103346b728d 100644
--- a/pkgs/by-name/in/inadyn/package.nix
+++ b/pkgs/by-name/in/inadyn/package.nix
@@ -20,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-R+DlhRZOwL/hBZAu4L7w7DAoHy1/1m8wsidSxByO74E=";
   };
 
+  postPatch = ''
+    substituteInPlace src/gnutls_hash.c \
+      --replace-fail '<nettle/sha.h>' '<nettle/sha1.h>' \
+      --replace-fail 'md5_digest(&ctx, MD5_DIGEST_SIZE, output)' 'md5_digest(&ctx, output)' \
+      --replace-fail 'sha1_digest(&ctx, SHA1_DIGEST_SIZE, output)' 'sha1_digest(&ctx, output)'
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
