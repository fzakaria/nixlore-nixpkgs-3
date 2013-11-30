From: "Kim Simmons" <zoomulator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafx2: Fixed install error.
Date: Sat, 30 Nov 2013 11:05:04 +0000
Message-ID: <1303.patch.e18686d8a0eb@nixpkgs.nixlore.dev>
In-Reply-To: <1303@nixpkgs.nixlore.dev>
References: <1303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1303/commits/e18686d8a0eb56c5c2e0353a37e77b9d4137d5bd
X-GitHub-Login: Zoomulator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad for not checking suggested changes.
---
 pkgs/applications/graphics/grafx2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/grafx2/default.nix b/pkgs/applications/graphics/grafx2/default.nix
index 53f49c59b9ad..6b7c9a27694a 100644
--- a/pkgs/applications/graphics/grafx2/default.nix
+++ b/pkgs/applications/graphics/grafx2/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
 
   preInstall = '' mkdir -p "$out" '';
 
+  installPhase = ''make install prefix="$out"'';
+
   meta = {
     description = "GrafX2 is a bitmap paint program inspired by the Amiga programs Deluxe Paint and Brilliance.";
     homepage = http://code.google.co/p/grafx2/;
