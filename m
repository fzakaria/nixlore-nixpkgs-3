From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] desync: remove obsolete test skips
Date: Mon, 21 Dec 2026 21:35:10 +0000
Message-ID: <605724.patch.0a39e271c365@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/0a39e271c365fe302fd415dc3b8dc68f49d0734b
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desync/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index 2d8276cb8920..3254b4def33f 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -28,16 +28,9 @@ buildGoModule (finalAttrs: {
 
   checkFlags =
     let
-      skippedTests = [
-        # "An error is expected but got nil" on btrfs/XFS, see folbricht/desync#469
-        "TestExtractWithInvalidSeeds/extract_with_corrupted_blob1_seed_and_a_valid_seed"
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      skippedTests = lib.optionals stdenv.hostPlatform.isDarwin [
         # sendfile(2) does not work with __darwinAllowLocalNetworking, see NixOS/nix#16632
-        "TestExtractAdaptiveConcurrency"
         "TestExtractAdaptiveNextToFixedStore"
-        "TestS3StoreGetChunk/fail"
-        "TestS3StoreGetChunk/recover"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
