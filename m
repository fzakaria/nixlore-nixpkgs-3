From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] WIP: prefer using stdenv.cc.targetPrefix.
Date: Sun, 30 Dec 2018 05:50:20 +0000
Message-ID: <53064.patch.37c8b5585598@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064/commits/37c8b5585598f6b3d15fff81f5adc21ca2abf811
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/OVMF/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 0f956694b9ef..5f9ce3fee158 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (edk2.setup projectDscPath {
     export EDK2_TOOLCHAIN=GCC49
 
     # Configures for cross-compiling
-    export ''${EDK2_TOOLCHAIN}_${hostArch}_PREFIX=${stdenv.targetPlatform.config}-
+    export ''${EDK2_TOOLCHAIN}_${hostArch}_PREFIX=${stdenv.cc.targetPrefix}
     export EDK2_HOST_ARCH=${hostArch}
 
     build \
