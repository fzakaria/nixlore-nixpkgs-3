From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] materialize: fix build with system libraries
Date: Wed, 23 Dec 2026 12:41:12 +0000
Message-ID: <606395.patch.2d943c7c2609@nixpkgs.nixlore.dev>
In-Reply-To: <606395@nixpkgs.nixlore.dev>
References: <606395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606395/commits/2d943c7c2609f4d752aa1fb12c008f61f71eccb8
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223124112.JSeOsyf1s76Pc1KVTUw53vjSXv8NUvk9yjqLOm_oC3o@z>

---
 pkgs/by-name/ma/materialize/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ma/materialize/package.nix b/pkgs/by-name/ma/materialize/package.nix
index 196f6769ed02..01c45aa5988c 100644
--- a/pkgs/by-name/ma/materialize/package.nix
+++ b/pkgs/by-name/ma/materialize/package.nix
@@ -15,6 +15,8 @@
   # buildInputs
   openssl,
   rdkafka,
+  rust-jemalloc-sys-unprefixed,
+  zstd,
 
   versionCheckHook,
   nix-update-script,
@@ -136,6 +138,10 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     openssl
     rdkafka
+    zstd
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    rust-jemalloc-sys-unprefixed
   ];
 
   # the check phase requires linking with rocksdb which can be a problem since
