From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] unigine-valley: 1.0-1 -> 1.0 (remove unnecessary release version)
Date: Fri, 16 Dec 2016 11:15:56 +0000
Message-ID: <21202.patch.0d1d1bd7e2bf@nixpkgs.nixlore.dev>
In-Reply-To: <21202@nixpkgs.nixlore.dev>
References: <21202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21202/commits/0d1d1bd7e2bf2c825ea7685ec1427d7dfc79113c
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream version is "1.0", so that's what the version of the Nix package should be too.
When I packaged this I wasn't aware that a Nix package could update without its version number
increasing, so I added an extra "release version" (like Arch Linux packages). Of course, this
isn't necessary.
---
 pkgs/applications/graphics/unigine-valley/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/unigine-valley/default.nix b/pkgs/applications/graphics/unigine-valley/default.nix
index 8fef29fa1073..d2b3756cecbb 100644
--- a/pkgs/applications/graphics/unigine-valley/default.nix
+++ b/pkgs/applications/graphics/unigine-valley/default.nix
@@ -16,7 +16,6 @@
 
 let
   version = "1.0";
-  pkgversion = "1";
 
   arch = if stdenv.system == "x86_64-linux" then
     "x64"
@@ -27,7 +26,7 @@ let
 
 in
   stdenv.mkDerivation {
-    name = "unigine-valley-${version}-${pkgversion}";
+    name = "unigine-valley-${version}";
 
     src = fetchurl {
       url = "http://assets.unigine.com/d/Unigine_Valley-${version}.run";
