From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] tpm2-tools: add upstream patch for openssl 4.1
Date: Thu, 10 Dec 2026 21:06:02 +0000
Message-ID: <600497.patch.f8c39040dfc6@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/f8c39040dfc6b2d43a49d683336d6ff860d9fb4d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes a missing include for openssl/err.h.
---
 pkgs/by-name/tp/tpm2-tools/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/tp/tpm2-tools/package.nix b/pkgs/by-name/tp/tpm2-tools/package.nix
index b06e6481914c..b06ff3a1cc8e 100644
--- a/pkgs/by-name/tp/tpm2-tools/package.nix
+++ b/pkgs/by-name/tp/tpm2-tools/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchurl,
+  fetchpatch,
   lib,
   pkg-config,
   makeWrapper,
@@ -21,6 +22,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-HLcxhcroFLThXHwtCyJkLWQPr0h3X0FWof2S7fhL73M=";
   };
 
+  patches = [
+    # fixes build with openssl 4.1
+    # https://github.com/tpm2-software/tpm2-tools/pull/3627
+    (fetchpatch {
+      name = "lib-objecth-include-openssl-errh.patch";
+      url = "https://github.com/tpm2-software/tpm2-tools/commit/c2b2c4e5cdc5bbc61779eb4271d5c317efb8c067.patch";
+      hash = "sha256-TW6/0avsOGK8aPebm11r3kODgx+NvV8N+IffSeY+/M8=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     makeWrapper
