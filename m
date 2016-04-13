From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "glfw3: apparently fix the build"
Date: Wed, 13 Apr 2016 21:37:11 +0000
Message-ID: <14668.patch.92f2c5f71ef5@nixpkgs.nixlore.dev>
In-Reply-To: <14668@nixpkgs.nixlore.dev>
References: <14668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14668/commits/92f2c5f71ef50a0c9d342aaa757a7fdb57aac7b8
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit be90eb047c03c74ccd6ca03703fb69696fc288f8.
---
 pkgs/development/libraries/glfw/3.x.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
index 094856b66ab7..681137cd590b 100644
--- a/pkgs/development/libraries/glfw/3.x.nix
+++ b/pkgs/development/libraries/glfw/3.x.nix
@@ -21,7 +21,6 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = "-DBUILD_SHARED_LIBS=ON";
-  NIX_LDFLAGS= "-lpthread -L${stdenv.cc.libc.out}/lib";
 
   meta = with stdenv.lib; { 
     description = "Multi-platform library for creating OpenGL contexts and managing input, including keyboard, mouse, joystick and time";
