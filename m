From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] pangomm_1_4: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:49 +0000
Message-ID: <610238.patch.ff1c1a619cbd@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/ff1c1a619cbd2b6a784be6b23d50cf4b9709d050
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pangomm_1_4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pangomm_1_4/package.nix b/pkgs/by-name/pa/pangomm_1_4/package.nix
index e9fb269b8f28..a8770df55920 100644
--- a/pkgs/by-name/pa/pangomm_1_4/package.nix
+++ b/pkgs/by-name/pa/pangomm_1_4/package.nix
@@ -12,7 +12,7 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pangomm";
   version = "2.46.5";
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   src = fetchurl {
-    url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
+    url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor finalAttrs.version}/pangomm-${finalAttrs.version}.tar.xz";
     hash = "sha256-OMoLBQsGXeTj2gwYLfZXQ3dXBju/DEtslWfdugGbHWg=";
   };
 
@@ -72,4 +72,4 @@ stdenv.mkDerivation rec {
       Pango forms the core of text and font handling for GTK.
     '';
   };
-}
+})
