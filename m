From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vdrift: fix build, allow parallel building
Date: Tue, 26 Dec 2017 10:16:58 +0000
Message-ID: <33070.patch.198dfac8bbab@nixpkgs.nixlore.dev>
In-Reply-To: <33070@nixpkgs.nixlore.dev>
References: <33070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33070/commits/198dfac8bbabccc02466541c8b18759471048a05
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VDrift previously failed to build on gcc 6. This isn't fixed in any
released version (I don't think the last released version being from
2014 helps), but the latest git version at least builds.
---
 pkgs/games/vdrift/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/vdrift/default.nix b/pkgs/games/vdrift/default.nix
index 27eef2614263..0170912dbaf0 100644
--- a/pkgs/games/vdrift/default.nix
+++ b/pkgs/games/vdrift/default.nix
@@ -2,14 +2,14 @@
   bullet, curl, gettext }:
 
 stdenv.mkDerivation rec {
-  version = "2014-10-20";
+  version = "git";
   name = "vdrift-${version}";
 
   src = fetchFromGitHub {
-    owner = "VDrift";
+    owner = "vdrift";
     repo = "vdrift";
-    rev = version;
-    sha256 = "09yny5qzdrpffq3xhqwfymsracwsxwmdd5xa8bxx9a56hhxbak2l";
+    rev = "12d444ed18395be8827a21b96cc7974252fce6d1";
+    sha256 = "001wq3c4n9wzxqfpq40b1jcl16sxbqv2zbkpy9rq2wf9h417q6hg";
   };
 
   data = fetchsvn {
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     chmod -R +w data
     sed -i -e s,/usr/local,$out, SConstruct
     export CXXFLAGS="$(pkg-config --cflags SDL2_image)"
-    scons
+    scons -j$NIX_BUILD_CORES
   '';
   installPhase = "scons install";
 
