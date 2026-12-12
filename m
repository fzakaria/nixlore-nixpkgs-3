From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] libiscsi: apply env.NIX_CFLAGS_COMPILE to all platforms
Date: Sat, 12 Dec 2026 15:20:49 +0000
Message-ID: <601400.patch.d4ff2dc9c5b6@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/d4ff2dc9c5b6d3d4d7ca1a341b2f277f736870f2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152049.O1nbuelquI0IhGyosuby70f2F4qdGegWW6vOj7p2StA@z>

it's a bit silly to keep adding to this platform list when the flags are
supported on all relevant compilers and the list of platforms keeps
growing.
---
 pkgs/by-name/li/libiscsi/package.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/li/libiscsi/package.nix b/pkgs/by-name/li/libiscsi/package.nix
index e7a75d63d740..05a41866112d 100644
--- a/pkgs/by-name/li/libiscsi/package.nix
+++ b/pkgs/by-name/li/libiscsi/package.nix
@@ -23,19 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  env =
-    lib.optionalAttrs
-      (stdenv.hostPlatform.is32bit || stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isRiscV)
-      {
-        NIX_CFLAGS_COMPILE = toString [
-          # iscsi-discard.c:223:57: error: format specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Werror,-Wformat]
-          "-Wno-error=format"
-          # multithreading.c:257:16: error: 'sem_init' is deprecated [-Werror,-Wdeprecated-declarations]
-          "-Wno-error=deprecated-declarations"
-          # scsi-lowlevel.c:1244:11: error: cast from 'uint8_t *' (aka 'unsigned char *') to 'uint16_t *' (aka 'unsigned short *') increases required alignment from 1 to 2 [-Werror,-Wcast-align]
-          "-Wno-error=cast-align"
-        ];
-      };
+  env.NIX_CFLAGS_COMPILE = toString [
+    # iscsi-discard.c:223:57: error: format specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Werror,-Wformat]
+    "-Wno-error=format"
+    # multithreading.c:257:16: error: 'sem_init' is deprecated [-Werror,-Wdeprecated-declarations]
+    "-Wno-error=deprecated-declarations"
+    # scsi-lowlevel.c:1244:11: error: cast from 'uint8_t *' (aka 'unsigned char *') to 'uint16_t *' (aka 'unsigned short *') increases required alignment from 1 to 2 [-Werror,-Wcast-align]
+    "-Wno-error=cast-align"
+  ];
 
   meta = {
     description = "iSCSI client library and utilities";
