From: "Ben Doyle" <benjamin.peter.doyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix mistaken change to top level packages
Date: Thu, 13 Mar 2014 21:13:13 +0000
Message-ID: <1937.patch.bc025bf63265@nixpkgs.nixlore.dev>
In-Reply-To: <1937@nixpkgs.nixlore.dev>
References: <1937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1937/commits/bc025bf63265530e40591eeeb05e5ecae1a2a4b2
X-GitHub-Login: zopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5740ab4b3347..4603179fafc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10512,7 +10512,7 @@ let
     desktopName = "Vimb";
   };
 
-  # VisualBoyAdvance = callPackage ../misc/emulators/VisualBoyAdvance { };
+  VisualBoyAdvance = callPackage ../misc/emulators/VisualBoyAdvance { };
 
   # Wine cannot be built in 64-bit; use a 32-bit build instead.
   wineStable = callPackage_i686 ../misc/emulators/wine/stable.nix {
