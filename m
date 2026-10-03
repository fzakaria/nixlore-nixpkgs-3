From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] smart-wallpaper: replace redshift with gammastep
Date: Sat, 03 Oct 2026 02:57:41 +0000
Message-ID: <569651.patch.29b3874ae40f@nixpkgs.nixlore.dev>
In-Reply-To: <569651@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651/commits/29b3874ae40f17d63a4b908c794a747fd5ffebf0
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former will soon be removed.
---
 pkgs/by-name/sm/smart-wallpaper/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smart-wallpaper/package.nix b/pkgs/by-name/sm/smart-wallpaper/package.nix
index 468df2ea0e37..fa8d6395eda7 100644
--- a/pkgs/by-name/sm/smart-wallpaper/package.nix
+++ b/pkgs/by-name/sm/smart-wallpaper/package.nix
@@ -7,7 +7,7 @@
   killall,
   xwinwrap,
   swaybg,
-  redshift,
+  gammastep,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -23,6 +23,10 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  postPatch = ''
+    substituteInPlace smart-wallpaper --replace-fail redshift gammastep
+  '';
+
   installPhase = ''
     install -Dm755 -t $out/bin smart-wallpaper
     wrapProgram $out/bin/smart-wallpaper \
@@ -32,7 +36,7 @@ stdenvNoCC.mkDerivation {
           killall
           xwinwrap
           swaybg
-          redshift
+          gammastep
         ]
       }
   '';
