From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] bear: drop RUST_LOG workaround
Date: Tue, 22 Dec 2026 11:38:11 +0000
Message-ID: <605959.patch.49529f816504@nixpkgs.nixlore.dev>
In-Reply-To: <605959@nixpkgs.nixlore.dev>
References: <605959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605959/commits/49529f8165047845895076f4b07ca20f1c894a11
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildRustPackage no longer exports an empty RUST_LOG.
---
 pkgs/by-name/be/bear/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
index eb721a44d1ef..024b3268a2a3 100644
--- a/pkgs/by-name/be/bear/package.nix
+++ b/pkgs/by-name/be/bear/package.nix
@@ -27,10 +27,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
   ];
 
-  # buildRustPackage sets RUST_LOG="", which env_logger parses as
-  # error-only, hiding warnings the tests assert on.
-  env.RUST_LOG = "info";
-
   # Run tests serially to reduce contention around their fixed startup deadlines.
   dontUseCargoParallelTests = true;
 
