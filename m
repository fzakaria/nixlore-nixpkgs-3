From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_{25,27,29,30,31,32}: fix build with clang 22+
Date: Sun, 27 Dec 2026 02:06:12 +0000
Message-ID: <607855.patch.24db68c4f5d9@nixpkgs.nixlore.dev>
In-Reply-To: <607855@nixpkgs.nixlore.dev>
References: <607855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607855/commits/24db68c4f5d951f5dec60bb76f7836b9c849077c
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GLM-5.3-Flash)
---
 pkgs/development/libraries/protobuf/generic.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index a7f0fed672b0..8704d9b3ba42 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -69,6 +69,16 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-SmwaUjOjjZulg/wgNmR/F5b8rhYA2wkKAjHIOxjcQdQ=";
       })
     ]
+    ++ lib.optionals ((lib.versionAtLeast version "25") && (lib.versionOlder version "33")) [
+      # remove a test using the HasBits<> empty initializer list ctor, which
+      # dereferences a null pointer (UB); rejected in constant evaluation by
+      # clang 22+ (CWG 2823), fixed upstream in 33.0
+      # https://github.com/protocolbuffers/protobuf/commit/5acc4899205ca70eea650c9b40f0bbbeaa901596
+      (fetchpatch {
+        url = "https://github.com/protocolbuffers/protobuf/commit/5acc4899205ca70eea650c9b40f0bbbeaa901596.patch";
+        hash = "sha256-K7EjEVaVFIR7TQjaFoeNmdo6qn8RB4GF8aupdxrunp0=";
+      })
+    ]
     ++ lib.optionals (lib.versions.major version == "29") [
       # fix temporary directory handling to avoid test failures on darwin
       # https://github.com/NixOS/nixpkgs/issues/464439
