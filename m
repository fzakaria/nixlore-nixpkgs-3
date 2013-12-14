From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] It is a first try to an expression for MPV video player.
Date: Sat, 14 Dec 2013 04:35:27 +0000
Message-ID: <1381.patch.e34aea6178d3@nixpkgs.nixlore.dev>
In-Reply-To: <1381@nixpkgs.nixlore.dev>
References: <1381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1381/commits/e34aea6178d3cf65d33ce768b6321e53d88ce0ab
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It certainly needs a bit of improvement and testing, but it works
nicely - so it's a good time to put it to the great public!
---
 pkgs/applications/video/mpv/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 4e1594e54f5d..bb91ca5beb5c 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -86,9 +86,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ python3 lua5 perl ];
 
-  postConfigure = ''
-    patchShebangs TOOLS
-  '';
 
 # There are almost no need of "configure flags", but some libraries
 # weren't detected; see the TODO comments below
@@ -99,6 +96,7 @@ stdenv.mkDerivation rec {
 
   configurePhase = ''
     python3 ${waf} configure --prefix=$out
+    patchShebangs TOOLS
   '';
 
   buildPhase = ''
