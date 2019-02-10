From: "HaoZeke" <rohit.goswami@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minuet: Fix build
Date: Sun, 10 Feb 2019 15:21:41 +0000
Message-ID: <55521.patch.5ab9f63c6c9e@nixpkgs.nixlore.dev>
In-Reply-To: <55521@nixpkgs.nixlore.dev>
References: <55521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55521/commits/5ab9f63c6c9e3435c57380107ba96ffa31c49420
X-GitHub-Login: HaoZeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/minuet.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/minuet.nix b/pkgs/applications/kde/minuet.nix
index efe850ab414d..f711f759272c 100644
--- a/pkgs/applications/kde/minuet.nix
+++ b/pkgs/applications/kde/minuet.nix
@@ -2,7 +2,7 @@
 , lib, extra-cmake-modules, gettext, python
 , drumstick, fluidsynth
 , kcoreaddons, kcrash, kdoctools
-, qtquickcontrols2, qtsvg, qttools
+, qtquickcontrols2, qtsvg, qttools, qtdeclarative
 }:
 
 mkDerivation {
@@ -12,7 +12,7 @@ mkDerivation {
     maintainers = with maintainers; [ peterhoeg ];
   };
 
-  nativeBuildInputs = [ extra-cmake-modules gettext kdoctools python ];
+  nativeBuildInputs = [ extra-cmake-modules gettext kdoctools python qtdeclarative ];
 
   propagatedBuildInputs = [
     drumstick fluidsynth
