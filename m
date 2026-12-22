From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] marmite: drop RUST_LOG workaround
Date: Tue, 22 Dec 2026 11:38:13 +0000
Message-ID: <605959.patch.50eae8bed0f0@nixpkgs.nixlore.dev>
In-Reply-To: <605959@nixpkgs.nixlore.dev>
References: <605959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605959/commits/50eae8bed0f0b1537ea865d2f724ac3371eef519
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildRustPackage no longer exports an empty RUST_LOG.
---
 pkgs/by-name/ma/marmite/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/ma/marmite/package.nix b/pkgs/by-name/ma/marmite/package.nix
index 86a5f9c8c613..ed0a93b63533 100644
--- a/pkgs/by-name/ma/marmite/package.nix
+++ b/pkgs/by-name/ma/marmite/package.nix
@@ -25,13 +25,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ zstd ];
 
-  # buildRustPackage sets RUST_LOG="" by default, which suppresses marmite's warn! output.
-  # These tests assert on that stderr output and would fail otherwise:
-  #   test_check_internal_links_warns_on_broken
-  #   test_check_media_links_warns_on_broken
-  #   test_static_drift_warning_for_core_files
-  logLevel = "marmite=warn";
-
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
