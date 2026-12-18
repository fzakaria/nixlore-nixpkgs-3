From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adwaita-icon-theme: split outputs
Date: Fri, 18 Dec 2026 06:18:18 +0000
Message-ID: <604075.patch.9f2d7aa5a8b8@nixpkgs.nixlore.dev>
In-Reply-To: <604075@nixpkgs.nixlore.dev>
References: <604075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604075/commits/9f2d7aa5a8b86090c95397f7d8548b4a79fb111c
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 71f2753d71c089c8d33f3bc909d41e51a82253b0, this now refers to
hicolor-icon-theme's dev output. This has a negligible impact on closure
size, but still sets off some alarm bells when searching built closures
for `-dev` output references, so let's split this theme's outputs the
same way.
---
 pkgs/by-name/ad/adwaita-icon-theme/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ad/adwaita-icon-theme/package.nix b/pkgs/by-name/ad/adwaita-icon-theme/package.nix
index 77a7bf3c1414..2a117a58fa4f 100644
--- a/pkgs/by-name/ad/adwaita-icon-theme/package.nix
+++ b/pkgs/by-name/ad/adwaita-icon-theme/package.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "adwaita-icon-theme";
   version = "51.0";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchurl {
     url = "mirror://gnome/sources/adwaita-icon-theme/${lib.versions.major finalAttrs.version}/adwaita-icon-theme-${finalAttrs.version}.tar.xz";
     hash = "sha256-ulYc88ljBaRxefpWBYVq1pXJI46gf3CTrr2bqAxOMjs=";
