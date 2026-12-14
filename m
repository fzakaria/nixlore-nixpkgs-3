From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimoire-deadlock: 1.35.1 -> 1.36.0
Date: Mon, 14 Dec 2026 13:37:03 +0000
Message-ID: <602324.patch.8f3fbb46c598@nixpkgs.nixlore.dev>
In-Reply-To: <602324@nixpkgs.nixlore.dev>
References: <602324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602324/commits/8f3fbb46c598efb9ef35d2b54d2a8436135bdcdc
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimoire-deadlock/package.nix | 34 +++----------------
 1 file changed, 4 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
index 1240add684b1..ae4890c0c8aa 100644
--- a/pkgs/by-name/gr/grimoire-deadlock/package.nix
+++ b/pkgs/by-name/gr/grimoire-deadlock/package.nix
@@ -16,49 +16,29 @@
   p7zip,
   xdg-utils,
   procps,
-  jq,
 }:
 
 let
-  social-src = fetchFromGitHub {
-    owner = "Slush97";
-    repo = "grimoire-social";
-    rev = "b5811d361450ebe8d863276392ad387a31d8295b";
-    hash = "sha256-D69CEBrGshmGTyoYA8d0CYTdTtmY0xIrpFHDnI2vNdY=";
-  };
   pnpm = pnpm_12;
   electron = electron_44;
 
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "grimoire-deadlock";
-  version = "1.35.1";
+  version = "1.36.0";
 
   src = fetchFromGitHub {
     owner = "Slush97";
     repo = "grimoire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C3BFeU7UsQYsj+LYg+crzvyoQs7X1VR2ETcjy+e7/A0=";
+    hash = "sha256-IjZhX7L8A/c8DXUV6/hkMyKzDI+c3yQkORwDY+JI7lA=";
   };
-  postUnpack = ''
-    cp -r ${social-src} "$(dirname "$sourceRoot")/grimoire-social"
-    chmod -R u+w "$(dirname "$sourceRoot")/grimoire-social" "$sourceRoot"
-  '';
-
-  postPatch = ''
-    lockedRev=$(jq -r '.nodes."grimoire-social".locked.rev' flake.lock)
-    if [[ "$lockedRev" != "${social-src.rev}" ]]; then
-      echo "grimoire-social pinned to ${social-src.rev}, upstream flake.lock wants $lockedRev"
-      exit 1
-    fi
-  '';
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    inherit (finalAttrs) postUnpack;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-GkJ1wSxBFcuzsHH+Uy/a9w1juFS5bUzH08vzujFK1HA=";
+    hash = "sha256-WaVS8byomMRbcdr1dsCRIrvkrlT9yW8Df2ix5/Ad2Cw=";
   };
 
   nativeBuildInputs = [
@@ -71,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     writableTmpDirAsHomeHook
     # node-gyp for the better-sqlite3 rebuild.
     python3
-    jq
   ];
 
   strictDeps = true;
@@ -82,11 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     GRIMOIRE_SOCIAL_BASE_URL = "https://grimoire-social.slusheliott.workers.dev";
   };
 
-  postConfigure = ''
-    mkdir -p ../grimoire-social/packages/social-types/node_modules
-    ln -s "$PWD/node_modules/zod" ../grimoire-social/packages/social-types/node_modules/zod
-  '';
-
   preBuild = ''
     mkdir -p resources/vpkmerge
     cp ${lib.getExe vpkmerge-cli} resources/vpkmerge/vpkmerge-linux-x86_64
@@ -163,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Mod manager and companion tool for Deadlock";
     homepage = "https://github.com/Slush97/grimoire";
-    changelog = "https://github.com/Slush97/grimoire/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/Slush97/grimoire/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "grimoire";
     maintainers = with lib.maintainers; [
