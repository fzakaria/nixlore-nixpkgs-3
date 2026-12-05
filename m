From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/72] rPackages.exifr: propagate perl and exiftool
Date: Sat, 05 Dec 2026 20:28:54 +0000
Message-ID: <598093.patch.ebb4ca2bcaa6@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/ebb4ca2bcaa6c15181c9829ef02aa87725159033
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202854.XzUfNo7CXIziCfyAkyP6yGxLls99PiBmz7hPlQ7B9B0@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0d2c111c9f27..768d1ffe400e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2742,6 +2742,10 @@ let
     dbarts = old.dbarts.override { platforms = lib.platforms.x86_64 ++ lib.platforms.x86; };
 
     exifr = old.exifr.overrideAttrs (attrs: {
+      propagatedBuildInputs = (attrs.propagatedBuildInputs or [ ]) ++ [
+        pkgs.perl
+        pkgs.exiftool
+      ];
       postPatch = ''
         for f in .onLoad .onAttach ; do
           substituteInPlace R/load_hook.R \
