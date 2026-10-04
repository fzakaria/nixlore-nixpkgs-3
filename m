From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] libnvidia-container: fetch the nvidia-modprobe source directly
Date: Sun, 04 Oct 2026 15:02:13 +0000
Message-ID: <570177.patch.636b7026af3a@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/636b7026af3aec8a93b0b09a98bc94293860499b
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004150213.DIRxEfDo6gwB1tfQ-vBusRnD1YcuoFhwKiAGJno9FJY@z>

It only needs the source tree, so fetch the NVIDIA/nvidia-modprobe archive with
fetchFromGitHub instead of overriding nvidia-modprobe.src. The hash is
unchanged: both fetch the same GitHub archive.

Assisted-by: omp:DeepSeek V4.1 Flash
---
 pkgs/by-name/li/libnvidia-container/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
index d7af07574237..908d80092bf9 100644
--- a/pkgs/by-name/li/libnvidia-container/package.nix
+++ b/pkgs/by-name/li/libnvidia-container/package.nix
@@ -13,14 +13,15 @@
   removeReferencesTo,
   replaceVars,
   applyPatches,
-  nvidia-modprobe,
   go,
 }:
 let
   modprobeVersion = "550.54.14";
   patchedModprobe = applyPatches {
-    src = nvidia-modprobe.src.override {
-      version = modprobeVersion;
+    src = fetchFromGitHub {
+      owner = "NVIDIA";
+      repo = "nvidia-modprobe";
+      rev = modprobeVersion;
       hash = "sha256-iBRMkvOXacs/llTtvc/ZC5i/q9gc8lMuUHxMbu8A+Kg=";
     };
     patches = [
