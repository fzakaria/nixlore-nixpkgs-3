From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "blood: run patchelf and strip only on Linux"
Date: Wed, 23 Dec 2026 12:00:01 +0000
Message-ID: <606380.patch.30061819415a@nixpkgs.nixlore.dev>
In-Reply-To: <606380@nixpkgs.nixlore.dev>
References: <606380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606380/commits/30061819415af0cf15404b578645fc2b085f99de
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f6bce8381e0db22b2d5b52ad00c3a970f61bf73c.
---
 pkgs/by-name/bl/blood/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bl/blood/package.nix b/pkgs/by-name/bl/blood/package.nix
index 72c86ae37b3c..3c84165eaa19 100644
--- a/pkgs/by-name/bl/blood/package.nix
+++ b/pkgs/by-name/bl/blood/package.nix
@@ -42,8 +42,6 @@ let
     llvmPackages.clang
     llvmPackages.lld
   ];
-
-  optionalLinux = lib.optionalString stdenv.hostPlatform.isLinux;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "blood";
@@ -61,9 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     makeBinaryWrapper
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux patchelf
-  ++ [
+    patchelf
     llvmPackages.clang
     llvmPackages.lld
   ];
@@ -91,12 +87,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $TMPDIR/seed
     tar -xzf ${seed} -C $TMPDIR/seed
-    ${optionalLinux ''patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $TMPDIR/seed/blood''}
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $TMPDIR/seed/blood
 
     mkdir -p stage
     sh tools/stage-bootstrap-ws.sh $TMPDIR/bootstrap-ws "$PWD"
     (cd $TMPDIR/bootstrap-ws && BLOOD_LTO=thin $TMPDIR/seed/blood --db $TMPDIR/stage1-db build blood.drive.main -o "$OLDPWD/stage/blood")
-    ${optionalLinux "strip --strip-all stage/blood"}
+    strip --strip-all stage/blood
 
     stage/blood build --std-store stage/std-store
 
@@ -106,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -R apps/bdev $TMPDIR/bdev-src/apps/bdev
     echo 'Workspace { members: ["std", "pkg/binfmt", "pkg/tar", "apps/bdev"] }' > $TMPDIR/bdev-src/workspace.blood
     (cd $TMPDIR/bdev-src && "$OLDPWD/stage/blood" --db $TMPDIR/bdev-db build bdev.main -o "$OLDPWD/stage/blood-dev")
-    ${optionalLinux "strip --strip-all stage/blood-dev"}
+    strip --strip-all stage/blood-dev
 
     sh tools/stage-compiler-share.sh --stage --root "$PWD" --version ${finalAttrs.version} \
       --bdev stage/blood-dev --share-out stage/share --readme-out stage/README.md \
