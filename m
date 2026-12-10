From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] pkcs11helper: add upstream patch for openssl 4
Date: Thu, 10 Dec 2026 21:06:01 +0000
Message-ID: <600497.patch.554bb5166203@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/554bb51662035edfdec258b05c4634b3fa75dee9
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssl 4 makes ASN1_TIME opaque, so accessor functions are required
instead of doing arithmetic on raw structure fields. backport the patch
which does so upstream.
---
 pkgs/by-name/pk/pkcs11helper/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/pk/pkcs11helper/package.nix b/pkgs/by-name/pk/pkcs11helper/package.nix
index 91470923b694..1d36f0352305 100644
--- a/pkgs/by-name/pk/pkcs11helper/package.nix
+++ b/pkgs/by-name/pk/pkcs11helper/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   openssl,
   autoreconfHook,
@@ -18,6 +19,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-0U3HK/6JmdNwus9fs6g86YrTAFVjgK/o7dQb69A5zlU=";
   };
 
+  patches = [
+    # openssl 4 makes ASN1_TIME opaque, so accessor functions are required
+    # instead of doing arithmetic on raw structure fields.
+    (fetchpatch {
+      name = "openssl4-compat.patch";
+      url = "https://github.com/OpenSC/pkcs11-helper/commit/59cc22b8d65669da599f1c435fdfe35d4e07db0e.patch";
+      excludes = [ "ChangeLog" ];
+      hash = "sha256-0iDn3zzF/EoX8iJ220rL20+psdLZK4diqdwsy8p7Oc4=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
