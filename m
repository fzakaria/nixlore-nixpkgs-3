From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] coolercontrold: 5.1.2 -> 5.2.1
Date: Sat, 21 Nov 2026 12:32:39 +0000
Message-ID: <591265.patch.94ecc5bc6d21@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/94ecc5bc6d210dd96e0c902798e4feca2fbafd8d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123239.mB1ApAh3xCApMLV1qEOofp14VMgOs5MC9jNvlzCHxa8@z>

Diff: https://gitlab.com/coolercontrol/coolercontrol/-/compare/5.1.2...5.2.1

Changelog: https://gitlab.com/coolercontrol/coolercontrol/-/releases/5.2.1

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/coolercontrold/package.nix | 6 +++---
 pkgs/by-name/co/coolercontrold/ui.nix      | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coolercontrold/package.nix b/pkgs/by-name/co/coolercontrold/package.nix
index 74961ffc716a..b9573eff12fa 100644
--- a/pkgs/by-name/co/coolercontrold/package.nix
+++ b/pkgs/by-name/co/coolercontrold/package.nix
@@ -19,7 +19,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "coolercontrold";
-  version = "5.1.2";
+  version = "5.2.1";
 
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "coolercontrol";
     repo = "coolercontrol";
     tag = finalAttrs.version;
-    hash = "sha256-Av0By/DxdBh0n0Og9fho3X8yizpSu2Joe39iM2GyxPg=";
+    hash = "sha256-fL5JFYPZxCNuwL3yaBjReE9fV+v7es4GPmqzaYYP190=";
   };
 
   postPatch = ''
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ hwdata ];
 
-  cargoHash = "sha256-2RJ1ZDQJ+j0sUhGaqEisiA3H3wEiz9l4CEYxzO6ktLg=";
+  cargoHash = "sha256-YtoqMGPJ3dwvt5FxVdMn//xHgVmkZwSTqXZW08GgOwQ=";
 
   postInstall = ''
     install -Dm444 systemd/coolercontrold.service -t $out/lib/systemd/system
diff --git a/pkgs/by-name/co/coolercontrold/ui.nix b/pkgs/by-name/co/coolercontrold/ui.nix
index 2cc9933ce58f..7bf583eb234d 100644
--- a/pkgs/by-name/co/coolercontrold/ui.nix
+++ b/pkgs/by-name/co/coolercontrold/ui.nix
@@ -10,7 +10,7 @@ buildNpmPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  npmDepsHash = "sha256-9zwQjaXwuzYVzTaBbIyjs/N074byZlRNntxJC0mpziw=";
+  npmDepsHash = "sha256-SZi3ctWUZYV3y6DorwZl9c7irNBZtn5Jm/aJTsNWsEw=";
 
   doCheck = true;
 
