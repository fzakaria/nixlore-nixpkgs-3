From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androidndkPkgs: pass a versioned target triple to clang
Date: Wed, 16 Dec 2026 13:25:19 +0000
Message-ID: <603199.patch.f031edb731b6@nixpkgs.nixlore.dev>
In-Reply-To: <603199@nixpkgs.nixlore.dev>
References: <603199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603199/commits/f031edb731b66593ab1df497d086e919f1e5241f
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NDK r30's sysroot headers reject unversioned target triples with
"Unversioned target triples are not supported!".
---
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index e2e8b3b2abb5..ccdff92fc83a 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -178,7 +178,7 @@ else
         echo "-D__ANDROID_API__=${stdenv.targetPlatform.androidSdkVersion}" >> $out/nix-support/cc-cflags
         # Android needs executables linked with -pie since version 5.0
         # Use -fPIC for compilation, and link with -pie if no -shared flag used in ldflags
-        echo "-target ${targetInfo.triple} -fPIC" >> $out/nix-support/cc-cflags
+        echo "-target ${targetInfo.triple}${androidSdkVersion} -fPIC" >> $out/nix-support/cc-cflags
         echo "-z,noexecstack -z,relro -z,now -z,muldefs" >> $out/nix-support/cc-ldflags
         echo 'expandResponseParams "$@"' >> $out/nix-support/add-flags.sh
         echo 'if [[ ! (" ''${params[@]} " =~ " -shared ") && ! (" ''${params[@]} " =~ " -no-pie ") ]]; then NIX_LDFLAGS_${suffixSalt}+=" -pie"; fi' >> $out/nix-support/add-flags.sh
