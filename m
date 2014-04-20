From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openscad: fix rendering
Date: Sun, 20 Apr 2014 10:05:32 +0000
Message-ID: <2329.patch.4a597189ebae@nixpkgs.nixlore.dev>
In-Reply-To: <2329@nixpkgs.nixlore.dev>
References: <2329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2329/commits/4a597189ebaede5150a1ca4966e9a8db0f3d4ec2
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Openscad results in segmentation fault while rendering if built with gcc-4.8.2,
build with gcc-4.6 instead.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 855176deeb52..7d1cc26c357b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8828,7 +8828,9 @@ let
 
   openjump = callPackage ../applications/misc/openjump { };
 
-  openscad = callPackage ../applications/graphics/openscad {};
+  openscad = callPackage ../applications/graphics/openscad {
+    stdenv = overrideGCC stdenv gcc46;
+  };
 
   opera = callPackage ../applications/networking/browsers/opera {
     inherit (pkgs.kde4) kdelibs;
