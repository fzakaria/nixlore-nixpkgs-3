From: "Travis Athougies" <iammisc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/80] Fix merge
Date: Thu, 23 May 2019 20:54:25 +0000
Message-ID: <61972.patch.ff5b18aa4d5c@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/ff5b18aa4d5c8b7e57a9b75cdb39adb05b2cd7d6
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/zstd/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index c4b1402258c8..0bb0dc070a56 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -18,8 +18,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "ZSTD_LEGACY_SUPPORT=${if legacySupport then "1" else "0"}"
-  ] ++ stdenv.lib.optional stdenv.targetPlatform.isMusl
-        "CFLAGS=\"-O3 -DBACKTRACES_ENABLE=0\"";
+  ];
 
   preBuild = stdenv.lib.optionalString stdenv.targetPlatform.isMusl ''
     makeFlagsArray+=(CFLAGS="-O3 -DBACKTRACES_ENABLE=0")
