From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dragonflydb: fix build
Date: Sun, 29 Nov 2026 18:16:03 +0000
Message-ID: <595159.patch.4c05f9768370@nixpkgs.nixlore.dev>
In-Reply-To: <595159@nixpkgs.nixlore.dev>
References: <595159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595159/commits/4c05f976837054ce97788c4b054ad6981f3f7d7c
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129181603.t71yaiZLaVOiL1Rbp3GH_SnhC9WHBWYimYzN9xCbSWw@z>

---
 pkgs/by-name/dr/dragonflydb/external-libs.patch | 3 +--
 pkgs/by-name/dr/dragonflydb/package.nix         | 4 ++++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/dragonflydb/external-libs.patch b/pkgs/by-name/dr/dragonflydb/external-libs.patch
index 7b0a7130171a..23a3de6ec996 100644
--- a/pkgs/by-name/dr/dragonflydb/external-libs.patch
+++ b/pkgs/by-name/dr/dragonflydb/external-libs.patch
@@ -31,9 +31,8 @@ index 5a98540..1c5ab6d 100644
  add_third_party(
    reflex
 -  URL https://github.com/Genivia/RE-flex/archive/refs/tags/v5.2.2.tar.gz
--  PATCH_COMMAND autoreconf -fi
 +  DOWNLOAD_COMMAND cp -r ${CMAKE_BINARY_DIR}/deps-nixpkgs/reflex/. <SOURCE_DIR>
-+  PATCH_COMMAND echo
+   PATCH_COMMAND autoreconf -fi
    CONFIGURE_COMMAND <SOURCE_DIR>/configure --disable-avx2 --prefix=${THIRD_PARTY_LIB_DIR}/reflex
            CXX=${CMAKE_CXX_COMPILER} CC=${CMAKE_C_COMPILER}
  )
diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
index 44b10952c423..ca8d91024706 100644
--- a/pkgs/by-name/dr/dragonflydb/package.nix
+++ b/pkgs/by-name/dr/dragonflydb/package.nix
@@ -141,6 +141,10 @@ stdenv.mkDerivation {
 
   postPatch = ''
     chmod +x helio/blaze.sh
+
+    # xxhash 0.8.4 moved cmake_unofficial/ to build/cmake/
+    substituteInPlace helio/cmake/third_party.cmake \
+      --replace-fail "SOURCE_SUBDIR cmake_unofficial" "SOURCE_SUBDIR build/cmake"
   '';
 
   preConfigure = ''
