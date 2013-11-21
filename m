From: "Kim Simmons" <zoomulator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Edit that was left out from the last commit.
Date: Thu, 21 Nov 2013 10:23:01 +0000
Message-ID: <1262.patch.1009ab8d68d7@nixpkgs.nixlore.dev>
In-Reply-To: <1262@nixpkgs.nixlore.dev>
References: <1262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1262/commits/1009ab8d68d73ac06429d5d84d6815e82aaabf7c
X-GitHub-Login: Zoomulator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/grafx2/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/grafx2/default.nix b/pkgs/applications/graphics/grafx2/default.nix
index d6b2044bff3c..53f49c59b9ad 100644
--- a/pkgs/applications/graphics/grafx2/default.nix
+++ b/pkgs/applications/graphics/grafx2/default.nix
@@ -14,10 +14,7 @@ stdenv.mkDerivation rec {
 
   preBuild = "cd src";
 
-  installPhase = ''
-    mkdir -p "$out"
-    make install prefix="$out"
-  '';
+  preInstall = '' mkdir -p "$out" '';
 
   meta = {
     description = "GrafX2 is a bitmap paint program inspired by the Amiga programs Deluxe Paint and Brilliance.";
