From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: Mark as broken on non-86_64 platforms
Date: Fri, 09 Mar 2018 13:25:49 +0000
Message-ID: <36642.patch.f521d3d4f3b9@nixpkgs.nixlore.dev>
In-Reply-To: <36642@nixpkgs.nixlore.dev>
References: <36642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36642/commits/f521d3d4f3b9b23f73c2bb510e649d237420260f
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
index eed964e3fa57..c9625dbe3f15 100644
--- a/pkgs/applications/science/math/sage/default.nix
+++ b/pkgs/applications/science/math/sage/default.nix
@@ -224,7 +224,15 @@ stdenv.mkDerivation rec {
       Mission: Creating a viable free open source alternative to Magma, Maple, Mathematica and Matlab.
     '';
     license = stdenv.lib.licenses.gpl2Plus;
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.all;
+    # Sage *should* run on all platforms. However this package probably doesn't
+    # build on most of them. For example the aarch64 hydra build failed. I
+    # suspect thats because the x86_64 build uses some pre-generated make
+    # artefacts that have to be rebuilt on other platforms (but fail to do so).
+    # I don't currently have a non-x86_64 system with nix to test on. If you
+    # want to fix the build for another system and need help, feel free to
+    # contact me (timokau).
+    broken = stdenv.system != "x86_64-linux";
     maintainers = with stdenv.lib.maintainers; [ timokau ];
   };
 }
