From: "clefru" <clemens@endorphin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/lib/make-disk-image.nix
Date: Mon, 26 Aug 2019 11:26:35 +0000
Message-ID: <67493.patch.60c8cf4e02f2@nixpkgs.nixlore.dev>
In-Reply-To: <67493@nixpkgs.nixlore.dev>
References: <67493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67493/commits/60c8cf4e02f240616e906d6333ebef23b6dfb382
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alyssa Ross <hi@alyssa.is>
---
 nixos/lib/make-disk-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index feb6d1940223..1cffca735632 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -186,7 +186,7 @@ let format' = format; in let
 
     echo "copying staging root to image..."
     cptofs -p ${optionalString (partitionTableType != "none") "-P ${rootPartition}"} -t ${fsType} -i $diskImage $root/* / ||
-      (echo "ERROR: cptofs failed. diskSize might be too small for closure."; exit 1)
+      (echo >&2 "ERROR: cptofs failed. diskSize might be too small for closure."; exit 1)
   '';
 in pkgs.vmTools.runInLinuxVM (
   pkgs.runCommand name
