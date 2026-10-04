From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nvidia-persistenced: use the platform's container loader
Date: Sun, 04 Oct 2026 15:02:21 +0000
Message-ID: <570177.patch.72f329d41ced@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/72f329d41cedef5f0853f28e119505811c072bb3
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004150221.TpU6QhNlgpTr7Dykc9JAnRFEiiYMAdtBSJKmUIzmUHs@z>

The copy for containers was pinned to /lib64/ld-linux-x86-64.so.2, which
aarch64 cannot start. Use /lib/ld-linux-aarch64.so.1 there instead.
---
 pkgs/os-specific/linux/nvidia-x11/persistenced.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index 118d1e398910..ba8c372b5c2c 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -58,7 +58,14 @@ stdenv.mkDerivation (finalAttrs: {
     # Save a copy of persistenced for mounting in containers
     mkdir $out/origBin
     cp $out/{bin,origBin}/nvidia-persistenced
-    patchelf --set-interpreter /lib64/ld-linux-x86-64.so.2 $out/origBin/nvidia-persistenced
+    patchelf --set-interpreter ${
+      if stdenv.hostPlatform.isx86_64 then
+        "/lib64/ld-linux-x86-64.so.2"
+      else if stdenv.hostPlatform.isAarch64 then
+        "/lib/ld-linux-aarch64.so.1"
+      else
+        throw "nvidia-persistenced: no container loader for ${stdenv.hostPlatform.system}"
+    } $out/origBin/nvidia-persistenced
 
     addDriverRunpath $out/bin/nvidia-persistenced
   '';
