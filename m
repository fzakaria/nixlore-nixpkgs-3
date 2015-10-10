From: "Mathnerd314" <mathnerd314.gph+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa_noglu: Bump LLVM version
Date: Sat, 10 Oct 2015 13:04:10 +0000
Message-ID: <10304.patch.6ebf5601ba39@nixpkgs.nixlore.dev>
In-Reply-To: <10304@nixpkgs.nixlore.dev>
References: <10304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10304/commits/6ebf5601ba39c802e334bb6ca65f567b5bb97685
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the gnome3 x86 test is failing, most likely due to the following line:
```
gnome-session[939]: LLVM ERROR: Do not know how to split the result of this operator!
```
This is due to LLVM not correctly detecting QEMU's CPU features: https://llvm.org/bugs/show_bug.cgi?id=23201
The referenced commits are included in LLVM 3.7 so updating mesa's LLVM should fix it.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea926a80dac4..9804dd4cff2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7561,7 +7561,7 @@ let
     # makes it slower, but during runtime we link against just mesa_drivers
     # through /run/opengl-driver*, which is overriden according to config.grsecurity
     grsecEnabled = true;
-    llvmPackages = llvmPackages_36;
+    llvmPackages = llvmPackages_37;
   });
   mesa_glu =  mesaDarwinOr (callPackage ../development/libraries/mesa-glu { });
   mesa_drivers = mesaDarwinOr (
