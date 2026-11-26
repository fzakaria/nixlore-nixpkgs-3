From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] bluebubbles: modernize
Date: Thu, 26 Nov 2026 14:41:44 +0000
Message-ID: <593662.patch.8fdf72f430d5@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/8fdf72f430d5ac20e44011b6b933ecd55c3eae9e
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144144.WRXU2ETOXZsk7HF3MEORCJk3A-lZOIzHXW4-y9ohiO0@z>

---
 pkgs/by-name/bl/bluebubbles/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluebubbles/package.nix b/pkgs/by-name/bl/bluebubbles/package.nix
index 88a601023d1a..090c55cf9f7f 100644
--- a/pkgs/by-name/bl/bluebubbles/package.nix
+++ b/pkgs/by-name/bl/bluebubbles/package.nix
@@ -26,14 +26,14 @@ let
     };
   };
 in
-flutter344.buildFlutterApplication rec {
+flutter344.buildFlutterApplication (finalAttrs: {
   pname = "bluebubbles";
   version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "BlueBubblesApp";
     repo = "bluebubbles-app";
-    tag = "v${version}+91";
+    tag = "v${finalAttrs.version}+91";
     hash = "sha256-NYX30yt7cFlhTQKLKzYKEjaA4ZKLNWg5HuKSgQiZIDM=";
   };
 
@@ -107,4 +107,4 @@ flutter344.buildFlutterApplication rec {
       zacharyweiss
     ];
   };
-}
+})
