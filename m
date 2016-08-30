From: "Peter Jones" <pjones@devalot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] slic3r: Add LWP for "Send to printer"
Date: Tue, 30 Aug 2016 03:04:21 +0000
Message-ID: <18105.patch.f231b2b3f790@nixpkgs.nixlore.dev>
In-Reply-To: <18105@nixpkgs.nixlore.dev>
References: <18105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18105/commits/f231b2b3f79020025eaabe4e8fae53e81651914c
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds a dependency on the LWP perl module so that Slic3r can
make HTTP connections to Octoprint and send G-code to a remote printer.

(cherry picked from commit f303a072c02d5659abc8b03e69f98f789745b4ab)
---
 pkgs/applications/misc/slic3r/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/slic3r/default.nix b/pkgs/applications/misc/slic3r/default.nix
index 5dd9795fba05..f07fba0b1c54 100644
--- a/pkgs/applications/misc/slic3r/default.nix
+++ b/pkgs/applications/misc/slic3r/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     EncodeLocale MathClipper ExtUtilsXSpp threads
     MathConvexHullMonotoneChain MathGeometryVoronoi MathPlanePath Moo
     IOStringy ClassXSAccessor Wx GrowlGNTP NetDBus ImportInto XMLSAX
-    ExtUtilsMakeMaker OpenGL WxGLCanvas ModuleBuild
+    ExtUtilsMakeMaker OpenGL WxGLCanvas ModuleBuild LWP
   ];
 
   desktopItem = makeDesktopItem {
