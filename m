From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] stop copying everything into the store
Date: Mon, 18 Aug 2014 19:04:54 +0000
Message-ID: <3661.patch.25b395bc8d8b@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661/commits/25b395bc8d8b1590723dc42edd97561611f8db68
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libunwind/native.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/libraries/libunwind/native.nix b/pkgs/development/libraries/libunwind/native.nix
index 10e552a28103..3220d20495ee 100644
--- a/pkgs/development/libraries/libunwind/native.nix
+++ b/pkgs/development/libraries/libunwind/native.nix
@@ -6,19 +6,9 @@ stdenv.mkDerivation {
   unpackPhase = ":";
   dontBuild = true;
 
-  # TODO: figure out if these are different in Mavericks + older
   installPhase = ''
     mkdir -p $out/lib
     cat ${/usr/lib/system/libunwind.dylib} > $out/lib/libunwind.dylib
-    /usr/bin/install_name_tool \
-      -change /usr/lib/system/libunwind.dylib ${/usr/lib/system/libunwind.dylib} \
-      -change /usr/lib/system/libsystem_malloc.dylib ${/usr/lib/system/libsystem_malloc.dylib} \
-      -change /usr/lib/system/libsystem_pthread.dylib ${/usr/lib/system/libsystem_pthread.dylib} \
-      -change /usr/lib/system/libsystem_platform.dylib ${/usr/lib/system/libsystem_platform.dylib} \
-      -change /usr/lib/system/libsystem_c.dylib ${/usr/lib/system/libsystem_c.dylib} \
-      -change /usr/lib/system/libdyld.dylib ${/usr/lib/system/libdyld.dylib} \
-      -change /usr/lib/system/libkeymgr.dylib ${/usr/lib/system/libkeymgr.dylib} \
-      $out/lib/libunwind.dylib
   '';
 
   meta.platforms = stdenv.lib.platforms.darwin;
