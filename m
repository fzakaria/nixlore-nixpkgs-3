From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sxiv: 1.2 -> 1.3
Date: Tue, 04 Nov 2014 07:48:40 +0000
Message-ID: <4826.patch.0b58d38dde72@nixpkgs.nixlore.dev>
In-Reply-To: <4826@nixpkgs.nixlore.dev>
References: <4826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4826/commits/0b58d38dde726a6970435f62730c445a8a6222d5
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sxiv/default.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/graphics/sxiv/default.nix b/pkgs/applications/graphics/sxiv/default.nix
index e7e52f91b499..60b513da7dc0 100644
--- a/pkgs/applications/graphics/sxiv/default.nix
+++ b/pkgs/applications/graphics/sxiv/default.nix
@@ -1,21 +1,22 @@
-{ stdenv, fetchgit, libX11, imlib2, giflib, libexif }:
+{ stdenv, fetchFromGitHub, libX11, imlib2, giflib, libexif }:
 
 stdenv.mkDerivation rec {
-  version = "1.3-git";
   name = "sxiv-${version}";
+  version = "1.3";
 
-  src = fetchgit {
-    url = "git@github.com:muennich/sxiv.git";
-    rev = "f55d9f4283f7133ab5a137fc04ee19d1df62fafb";
-    sha256 = "85f734f40fdc837514b72694de12bac92fe130286fa6f1dc374e94d575ca8280";
+  src = fetchFromGitHub {
+    owner = "muennich";
+    repo = "sxiv";
+    rev = "v1.3";
+    sha256 = "1p8ya15fb77dwb7x2a0xypxx5gvs8pzcllakvxiib1jh1kgzp868";
   };
 
-  postUnpack = ''
-    substituteInPlace $sourceRoot/Makefile \
-      --replace /usr/local $out
-  '';
+  preBuild = ''ln -s config.def.h config.h'';
 
   buildInputs = [ libX11 imlib2 giflib libexif ];
+
+  prePatch = ''sed -i "s@/usr/local@$out@" Makefile'';
+
   meta = {
     description = "Simple X Image Viewer";
     homepage = "https://github.com/muennich/sxiv";
