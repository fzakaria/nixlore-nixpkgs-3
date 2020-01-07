From: =?utf-8?q?Hernawan_Fa=C3=AFz_Abdillah?= <3030950+Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv.lldb: Fix libssl not found
Date: Tue, 07 Jan 2020 12:11:46 +0000
Message-ID: <77218.patch.82a2a9eabff5@nixpkgs.nixlore.dev>
In-Reply-To: <77218@nixpkgs.nixlore.dev>
References: <77218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77218/commits/82a2a9eabff56ac39750df883fc094db87c4ae12
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/lldb.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/lldb.nix b/pkgs/development/mobile/androidenv/lldb.nix
index d812a679c021..e8a158c01ec7 100644
--- a/pkgs/development/mobile/androidenv/lldb.nix
+++ b/pkgs/development/mobile/androidenv/lldb.nix
@@ -3,7 +3,7 @@
 deployAndroidPackage {
   inherit package os;
   buildInputs = [ autoPatchelfHook ]
-    ++ lib.optional (os == "linux") [ pkgs.glibc pkgs.stdenv.cc.cc pkgs.zlib pkgs.openssl.out pkgs.ncurses5 ];
+    ++ lib.optional (os == "linux") [ pkgs.glibc pkgs.stdenv.cc.cc pkgs.zlib pkgs.openssl_1_0_2.out pkgs.ncurses5 ];
   patchInstructions = lib.optionalString (os == "linux") ''
     addAutoPatchelfSearchPath $packageBaseDir/lib
     autoPatchelf $packageBaseDir/lib
