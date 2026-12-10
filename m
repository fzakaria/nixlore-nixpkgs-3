From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] softhsm: add upstream patches for openssl 4
Date: Thu, 10 Dec 2026 21:06:00 +0000
Message-ID: <600497.patch.0e9db428f6a9@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/0e9db428f6a9322f8c04ba8c1fcfa0c3f059adcf
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssl 4.0 makes the asn1 string types opaque, so use the correct
accessor functions instead. upstream bundled the fixes along with fixes
for memory leaks, so we fetch those for good measure as well.

same patches in fedora: https://src.fedoraproject.org/rpms/softhsm/blob/ea9f8ed257afcf5c5534dc3063ae9d329ea4f7c7/f/memory-leaks-and-openssl-4.patch
---
 pkgs/by-name/so/softhsm/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
index 851b9f5544cf..112a261ed618 100644
--- a/pkgs/by-name/so/softhsm/package.nix
+++ b/pkgs/by-name/so/softhsm/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   openssl,
   sqlite,
   autoreconfHook,
@@ -19,6 +20,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-gwqdgGCVPQwPkE6gFlZxZdk6Ln/qZn3CmMfbcLm9p04=";
   };
 
+  patches = [
+    # openssl 4.0 makes the asn1 string types opaque, so use the correct
+    # accessor functions instead. upstream bundled the fixes along with fixes
+    # for memory leaks, so we fetch those for good measure as well.
+    (fetchpatch {
+      name = "memory-leak-in-ossl-bytestring2oid.patch";
+      url = "https://github.com/softhsm/SoftHSMv2/commit/57e10cbbe75069be92c7e9720c180a05833481fc.patch";
+      hash = "sha256-P+9LO/vAfHnJq3ee1V4xQrgJ8lve+geC+p4pY6Eklxs=";
+    })
+    (fetchpatch {
+      name = "memory-leak-in-eddsa-printablestring-and-openssl4-compat.patch";
+      url = "https://github.com/softhsm/SoftHSMv2/commit/d23ea09d318c03c033420d065f1c64b019cc94ed.patch";
+      hash = "sha256-CZZoNPDcd7gBURCTFYU1MaI58PzD3ks5R0RMjZTDqiE=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
   ];
