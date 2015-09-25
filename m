From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] alsa-tools: change phases order
Date: Fri, 25 Sep 2015 10:29:00 +0000
Message-ID: <10053.patch.4c7fc52dcae6@nixpkgs.nixlore.dev>
In-Reply-To: <10053@nixpkgs.nixlore.dev>
References: <10053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10053/commits/4c7fc52dcae688377f9caaaf5d57362630abd6de
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/alsa-tools/default.nix b/pkgs/os-specific/linux/alsa-tools/default.nix
index 5eb3d90a600e..7c53c6c3a822 100644
--- a/pkgs/os-specific/linux/alsa-tools/default.nix
+++ b/pkgs/os-specific/linux/alsa-tools/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  phases = "unpackPhase patchPhase configurePhase buildPhase fixupPhase installPhase";
+  phases = "unpackPhase patchPhase configurePhase buildPhase installPhase fixupPhase";
 
   buildInputs = [ alsaLib pkgconfig gtk gtk3 fltk13 qt4 ];
 
