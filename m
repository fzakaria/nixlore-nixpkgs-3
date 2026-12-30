From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmediainfo: fix with libzen 0.4.42
Date: Wed, 30 Dec 2026 19:02:06 +0000
Message-ID: <609535.patch.54b1647151c0@nixpkgs.nixlore.dev>
In-Reply-To: <609535@nixpkgs.nixlore.dev>
References: <609535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609535/commits/54b1647151c054ba9afa5b2cb58193ed986f4a0e
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The public field BufferUnderRun was turned into a private with an
accessor function of the same name.
---
 pkgs/by-name/li/libmediainfo/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmediainfo/package.nix b/pkgs/by-name/li/libmediainfo/package.nix
index d563cb7ab009..b8af298aac12 100644
--- a/pkgs/by-name/li/libmediainfo/package.nix
+++ b/pkgs/by-name/li/libmediainfo/package.nix
@@ -30,7 +30,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "MediaInfoLib/Project/GNU/Library";
 
-  postPatch = lib.optionalString (stdenv.cc.targetPrefix != "") ''
+  postPatch = ''
+    # libzen 0.4.42 turned BitStream_Fast::BufferUnderRun from a public
+    # field into a const accessor method.
+    substituteInPlace ../../../Source/MediaInfo/File__Analyze.cpp \
+      --replace-fail 'BS->BufferUnderRun' 'BS->BufferUnderRun()'
+    substituteInPlace ../../../Source/MediaInfo/Video/File_Ffv1.cpp \
+      --replace-fail 'BS->BufferUnderRun' 'BS->BufferUnderRun()'
+  ''
+  + lib.optionalString (stdenv.cc.targetPrefix != "") ''
     substituteInPlace configure.ac \
       --replace "pkg-config " "${stdenv.cc.targetPrefix}pkg-config "
   '';
