From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] coolercontrold: 5.1.2 -> 5.2.0
Date: Sat, 19 Dec 2026 17:14:17 +0000
Message-ID: <604733.patch.254f7467fdf5@nixpkgs.nixlore.dev>
In-Reply-To: <604733@nixpkgs.nixlore.dev>
References: <604733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604733/commits/254f7467fdf58f2701988d39ee5ee3b7cce4aa42
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/coolercontrol/coolercontrol/-/compare/5.1.2...5.2.0

Changelog: https://gitlab.com/coolercontrol/coolercontrol/-/releases/5.2.0

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/coolercontrold/package.nix | 6 +++---
 pkgs/by-name/co/coolercontrold/ui.nix      | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coolercontrold/package.nix b/pkgs/by-name/co/coolercontrold/package.nix
index 74961ffc716a..474c8b2f74ac 100644
--- a/pkgs/by-name/co/coolercontrold/package.nix
+++ b/pkgs/by-name/co/coolercontrold/package.nix
@@ -19,7 +19,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "coolercontrold";
-  version = "5.1.2";
+  version = "5.2.0";
 
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "coolercontrol";
     repo = "coolercontrol";
     tag = finalAttrs.version;
-    hash = "sha256-Av0By/DxdBh0n0Og9fho3X8yizpSu2Joe39iM2GyxPg=";
+    hash = "sha256-EZR/1u58oERjbht8wSRgV31cK83ocWDixV2EC/5r/9s=";
   };
 
   postPatch = ''
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ hwdata ];
 
-  cargoHash = "sha256-2RJ1ZDQJ+j0sUhGaqEisiA3H3wEiz9l4CEYxzO6ktLg=";
+  cargoHash = "sha256-f1gqyrpHkl26XUm8A0+rawggbGc0CtXEwg9XkJpftDs=";
 
   postInstall = ''
     install -Dm444 systemd/coolercontrold.service -t $out/lib/systemd/system
diff --git a/pkgs/by-name/co/coolercontrold/ui.nix b/pkgs/by-name/co/coolercontrold/ui.nix
index 2cc9933ce58f..d897a2b96b19 100644
--- a/pkgs/by-name/co/coolercontrold/ui.nix
+++ b/pkgs/by-name/co/coolercontrold/ui.nix
@@ -10,7 +10,7 @@ buildNpmPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  npmDepsHash = "sha256-9zwQjaXwuzYVzTaBbIyjs/N074byZlRNntxJC0mpziw=";
+  npmDepsHash = "sha256-r/n/qwQPxFfPRsNtm0Ja5dR/m5foi/JkEyWIwyzoa4c=";
 
   doCheck = true;
 
