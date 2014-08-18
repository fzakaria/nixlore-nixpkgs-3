From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] libunwindNative for darwin only
Date: Mon, 18 Aug 2014 19:04:46 +0000
Message-ID: <3661.patch.799f4444778d@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661/commits/799f4444778dc804f950e9559c46144bd7f7f0be
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libunwind/native.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libunwind/native.nix b/pkgs/development/libraries/libunwind/native.nix
index dd2ebb6a6422..10e552a28103 100644
--- a/pkgs/development/libraries/libunwind/native.nix
+++ b/pkgs/development/libraries/libunwind/native.nix
@@ -6,6 +6,7 @@ stdenv.mkDerivation {
   unpackPhase = ":";
   dontBuild = true;
 
+  # TODO: figure out if these are different in Mavericks + older
   installPhase = ''
     mkdir -p $out/lib
     cat ${/usr/lib/system/libunwind.dylib} > $out/lib/libunwind.dylib
@@ -19,4 +20,6 @@ stdenv.mkDerivation {
       -change /usr/lib/system/libkeymgr.dylib ${/usr/lib/system/libkeymgr.dylib} \
       $out/lib/libunwind.dylib
   '';
+
+  meta.platforms = stdenv.lib.platforms.darwin;
 }
