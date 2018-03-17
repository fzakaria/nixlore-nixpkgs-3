From: "Michael Bishop" <michael.bishop@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/44] make rocksdb use cmake (doesnt work)
Date: Sat, 17 Mar 2018 15:42:11 +0000
Message-ID: <37254.patch.3443dd3c7e1a@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/3443dd3c7e1a083854f4df5b6ee4c5c307a0634a
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rocksdb/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
index 8c7a99760d97..1783c51ad32b 100644
--- a/pkgs/development/libraries/rocksdb/default.nix
+++ b/pkgs/development/libraries/rocksdb/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , fetchFromGitHub
 , fixDarwinDylibNames
-, which, perl
+, which, perl, cmake
 
 # Optional Arguments
 , snappy ? null, google-gflags ? null, zlib ? null, bzip2 ? null, lz4 ? null
@@ -33,6 +33,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ which perl snappy google-gflags ];
   buildInputs = [ zlib bzip2 lz4 malloc fixDarwinDylibNames ];
 
+  crossAttrs = {
+    nativeBuildInputs = [ which perl snappy google-gflags cmake ];
+  };
+
   postPatch = ''
     # Hack to fix typos
     sed -i 's,#inlcude,#include,g' build_tools/build_detect_platform
