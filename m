From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] materialize: fix build with GCC 16
Date: Wed, 23 Dec 2026 12:41:14 +0000
Message-ID: <606395.patch.1016ef7a1a2b@nixpkgs.nixlore.dev>
In-Reply-To: <606395@nixpkgs.nixlore.dev>
References: <606395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606395/commits/1016ef7a1a2b1f3a9e46c4cb27eedecf5e418ca6
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223124114.zcVD9u0SYmDgewlKyt6Sd2je69J0lILbAbjUBSC_kbw@z>

---
 pkgs/by-name/ma/materialize/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ma/materialize/package.nix b/pkgs/by-name/ma/materialize/package.nix
index bc44f88613cb..64f02dc80740 100644
--- a/pkgs/by-name/ma/materialize/package.nix
+++ b/pkgs/by-name/ma/materialize/package.nix
@@ -121,6 +121,15 @@ rustPlatform.buildRustPackage rec {
         hash = "sha256-xG3RQg2vF+XW9IiYWaNyOF39WipSeoZGrygsOJ3XgIs=";
       }
     }
+
+    # The bundled RocksDB misses #include <cstdint>, which breaks with GCC 16
+    pushd "$cargoDepsCopy/source-git-4/librocksdb-sys-0.11.0+8.3.2/rocksdb"
+    substituteInPlace \
+      db/blob/blob_file_meta.h \
+      include/rocksdb/trace_record.h \
+      include/rocksdb/trace_record_result.h \
+      --replace-fail '#include <string>' $'#include <cstdint>\n#include <string>'
+    popd
   '';
 
   env = {
