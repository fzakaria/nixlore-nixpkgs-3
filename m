From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] slicer: Add all optional dependencies.
Date: Wed, 12 Jun 2013 20:09:30 +0000
Message-ID: <614.patch.e36291c69b3b@nixpkgs.nixlore.dev>
In-Reply-To: <614@nixpkgs.nixlore.dev>
References: <614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/614/commits/e36291c69b3b7910f6b78a70bd075c4d645d97fa
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/misc/slic3r/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/slic3r/default.nix b/pkgs/applications/misc/slic3r/default.nix
index 71c31901eab3..6291b1347822 100644
--- a/pkgs/applications/misc/slic3r/default.nix
+++ b/pkgs/applications/misc/slic3r/default.nix
@@ -3,6 +3,7 @@
 let
   perlInputs = with perlPackages; [
     BoostGeometryUtils
+    ClassXSAccessor
     EncodeLocale
     IOStringy
     MathClipper
@@ -11,6 +12,8 @@ let
     MathGeometryVoronoi
     MathPlanePath
     Moo
+    Wx
+    XMLSAX
   ];
 in
 stdenv.mkDerivation {
