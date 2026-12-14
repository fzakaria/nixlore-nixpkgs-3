From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimoire-deadlock: 1.35.1 -> 1.36.0
Date: Mon, 14 Dec 2026 13:37:03 +0000
Message-ID: <602324.patch.bc9ff02c26e4@nixpkgs.nixlore.dev>
In-Reply-To: <602324@nixpkgs.nixlore.dev>
References: <602324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602324/commits/bc9ff02c26e4fcb99398083ec7cc6c0f9cac4637
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimoire-deadlock/package.nix | 28 ++-----------------
 1 file changed, 2 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
index 1240add684b1..7f8d92983bf5 100644
--- a/pkgs/by-name/gr/grimoire-deadlock/package.nix
+++ b/pkgs/by-name/gr/grimoire-deadlock/package.nix
@@ -20,12 +20,6 @@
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
 
@@ -38,27 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -82,11 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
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
