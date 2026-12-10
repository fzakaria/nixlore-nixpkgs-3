From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] valkey: add upstream patch for openssl 4
Date: Thu, 10 Dec 2026 21:06:04 +0000
Message-ID: <600497.patch.2b054bdaf658@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/2b054bdaf65863331d16aaac512a0341c0b01f86
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valkey/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index 359b57b80d6a..091cbae17d24 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   jemalloc,
   pkg-config,
   nixosTests,
@@ -33,7 +34,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hGtcm02Ir8xRULg/vBD0p4uqZT3qyOAfSiY8O57uF0I=";
   };
 
-  patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
+  patches = [
+    # valkey builds with -Werror=deprecated-declarations, so grab the
+    # conditional usage of non-deprecated functions in openssl 4+
+    (fetchpatch {
+      name = "openssl4-compat.patch";
+      url = "https://github.com/valkey-io/valkey/commit/aee49d498e9d3048c79cb708db00f364ce27b89e.patch";
+      hash = "sha256-tkATxFVKdRRMebjDs1//ylT1KT8NdyKuaPPCTRyVgkM=";
+    })
+  ]
+  ++ lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
 
   nativeBuildInputs = [ pkg-config ];
 
