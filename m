From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_25: fix build with clang 23
Date: Sun, 27 Dec 2026 02:06:12 +0000
Message-ID: <607855.patch.6e6bec653a35@nixpkgs.nixlore.dev>
In-Reply-To: <607855@nixpkgs.nixlore.dev>
References: <607855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607855/commits/6e6bec653a3500683eba8dca5a4fb04fc63964c4
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (Inkling 2 Small)
---
 pkgs/development/libraries/protobuf/generic.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index a7f0fed672b0..601b1e98ca7d 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -69,6 +69,16 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-SmwaUjOjjZulg/wgNmR/F5b8rhYA2wkKAjHIOxjcQdQ=";
       })
     ]
+    ++ lib.optionals (lib.versions.major version == "25") [
+      # remove a test using the HasBits<> empty initializer list ctor, which
+      # dereferences a null pointer and is rejected by newer clang in constexpr
+      # evaluation
+      # https://github.com/protocolbuffers/protobuf/commit/5acc4899205ca70eea650c9b40f0bbbeaa901596
+      (fetchpatch {
+        url = "https://github.com/protocolbuffers/protobuf/commit/5acc4899205ca70eea650c9b40f0bbbeaa901596.patch";
+        hash = "sha256-K7EjEVaVFIR7TQjaFoeNmdo6qn8RB4GF8aupdxrunp0=";
+      })
+    ]
     ++ lib.optionals (lib.versions.major version == "29") [
       # fix temporary directory handling to avoid test failures on darwin
       # https://github.com/NixOS/nixpkgs/issues/464439
