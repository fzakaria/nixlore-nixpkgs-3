From: "sakompella" <87831937+sakompella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blood: run patchelf and strip only on Linux
Date: Wed, 23 Dec 2026 05:02:36 +0000
Message-ID: <606273.patch.f6bce8381e0d@nixpkgs.nixlore.dev>
In-Reply-To: <606273@nixpkgs.nixlore.dev>
References: <606273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606273/commits/f6bce8381e0db22b2d5b52ad00c3a970f61bf73c
X-GitHub-Login: sakompella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Prime Agent (claude-opus-5-5)
---
 pkgs/by-name/bl/blood/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/blood/package.nix b/pkgs/by-name/bl/blood/package.nix
index 3c84165eaa19..72c86ae37b3c 100644
--- a/pkgs/by-name/bl/blood/package.nix
+++ b/pkgs/by-name/bl/blood/package.nix
@@ -42,6 +42,8 @@ let
     llvmPackages.clang
     llvmPackages.lld
   ];
+
+  optionalLinux = lib.optionalString stdenv.hostPlatform.isLinux;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "blood";
@@ -59,7 +61,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     makeBinaryWrapper
-    patchelf
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux patchelf
+  ++ [
     llvmPackages.clang
     llvmPackages.lld
   ];
@@ -87,12 +91,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $TMPDIR/seed
     tar -xzf ${seed} -C $TMPDIR/seed
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $TMPDIR/seed/blood
+    ${optionalLinux ''patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $TMPDIR/seed/blood''}
 
     mkdir -p stage
     sh tools/stage-bootstrap-ws.sh $TMPDIR/bootstrap-ws "$PWD"
     (cd $TMPDIR/bootstrap-ws && BLOOD_LTO=thin $TMPDIR/seed/blood --db $TMPDIR/stage1-db build blood.drive.main -o "$OLDPWD/stage/blood")
-    strip --strip-all stage/blood
+    ${optionalLinux "strip --strip-all stage/blood"}
 
     stage/blood build --std-store stage/std-store
 
@@ -102,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -R apps/bdev $TMPDIR/bdev-src/apps/bdev
     echo 'Workspace { members: ["std", "pkg/binfmt", "pkg/tar", "apps/bdev"] }' > $TMPDIR/bdev-src/workspace.blood
     (cd $TMPDIR/bdev-src && "$OLDPWD/stage/blood" --db $TMPDIR/bdev-db build bdev.main -o "$OLDPWD/stage/blood-dev")
-    strip --strip-all stage/blood-dev
+    ${optionalLinux "strip --strip-all stage/blood-dev"}
 
     sh tools/stage-compiler-share.sh --stage --root "$PWD" --version ${finalAttrs.version} \
       --bdev stage/blood-dev --share-out stage/share --readme-out stage/README.md \
