From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mission-center: fix build
Date: Fri, 25 Dec 2026 15:51:25 +0000
Message-ID: <607267.patch.4f79413b2afd@nixpkgs.nixlore.dev>
In-Reply-To: <607267@nixpkgs.nixlore.dev>
References: <607267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607267/commits/4f79413b2afd45380d615fe650e8a817b022b5f1
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mission-center/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mission-center/package.nix b/pkgs/by-name/mi/mission-center/package.nix
index c13f88e3322a..49806f9965c3 100644
--- a/pkgs/by-name/mi/mission-center/package.nix
+++ b/pkgs/by-name/mi/mission-center/package.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace "$SRC_NVTOP_DIR/nvtop.json" \
         --replace-fail "nvtop-${nvtop.rev}" "nvtop-src"
 
-      DEST_NVTOP_DIR=$SRC_DIR/build/subprojects/magpie/src/debug/build/native/nvtop-src
+      DEST_NVTOP_DIR=$SRC_DIR/build/subprojects/magpie/src/debug/build/magpie-platform-linux/native/nvtop-src
 
       mkdir -p "$DEST_NVTOP_DIR"
       cp -r --no-preserve=mode,ownership "${nvtop}"/* "$DEST_NVTOP_DIR"
