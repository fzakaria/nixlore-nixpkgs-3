From: "Joshua Fern" <JoshuaFern@ProtonMail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] add cflags and change to makeFlagsArray
Date: Wed, 22 Apr 2020 02:37:58 +0000
Message-ID: <85744.patch.b7e45f7bf1af@nixpkgs.nixlore.dev>
In-Reply-To: <85744@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744/commits/b7e45f7bf1afbf614ab5fc4ac0f241d343070d8f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dosbox-staging/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
index d8f3d4b2777d..c776241d9b55 100644
--- a/pkgs/misc/emulators/dosbox-staging/default.nix
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -16,8 +16,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig autoconf autoconf-archive automake autoreconfHook ];
   buildInputs = [ SDL2 libGL libGLU libogg opusfile alsaLib SDL2_net ];
-  
-  CXXFLAGS = "-O3 -DNDEBUG";
+
+  preBuild = ''
+    makeFlagsArray+=(CFLAGS="-O3 -DNDEBUG" CXXFLAGS="-O3 -DNDEBUG")
+  '';
 
   postInstall = ''
     mkdir -p $out/share/applications
