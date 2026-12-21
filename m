From: "Esteve Fernandez" <33620+esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply batched suggestions from code review
Date: Mon, 21 Dec 2026 22:08:47 +0000
Message-ID: <605737.patch.02335d4abc21@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/02335d4abc21430fa16735aec8c3becca2e1d401
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220847.pGERjy0k93zxzlFABUUa6I326xpN8WpsrxbjHfJHXj0@z>

Co-authored-by: Niklas Korz <niklas@niklaskorz.de>
---
 pkgs/by-name/ta/tangled-knot/package.nix    | 10 ++++++++--
 pkgs/by-name/ta/tangled-spindle/package.nix |  8 ++++++--
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
index 07719a9216ce..e200cf12cb84 100644
--- a/pkgs/by-name/ta/tangled-knot/package.nix
+++ b/pkgs/by-name/ta/tangled-knot/package.nix
@@ -13,6 +13,8 @@
   writableTmpDirAsHomeHook,
   nix-update-script,
   nixosTests,
+  
+  withKnotMigrate ? stdenv.hostPlatform.isLinux,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -31,28 +33,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [
     "--package"
     "knot-server"
+  ] ++ lib.optionals withKnotMigrate [
     "--package"
     "knot-migrate"
   ];
 
   nativeBuildInputs = [
     pkg-config
-    protobuf
   ];
 
   buildInputs = [
     aws-lc
     zstd
     rust-jemalloc-sys
+  ] ++ lib.optionals withKnotMigrate [
     sqlite
   ];
 
-  cargoTestFlags = finalAttrs.cargoBuildFlags;
+  cargoTestFlags = finalAttrs.cargoBuildFlags ++ lib.optionals stdenv.hostPlatform.isLinux [ "--package=knot-*" ];
 
   nativeCheckInputs = [
     cacert
     gitMinimal
     writableTmpDirAsHomeHook
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    git-lfs
+    openssh # ssh-keygen
   ];
 
   # Tests start servers on localhost
diff --git a/pkgs/by-name/ta/tangled-spindle/package.nix b/pkgs/by-name/ta/tangled-spindle/package.nix
index af34522f7be7..fa124cf96ab0 100644
--- a/pkgs/by-name/ta/tangled-spindle/package.nix
+++ b/pkgs/by-name/ta/tangled-spindle/package.nix
@@ -39,8 +39,12 @@ buildGoModule (finalAttrs: {
   # hydrant-ffi is a static library whose own dependencies are left to the final link.
   # Its sha2-asm objects lack a .note.GNU-stack section, which would otherwise give ELF
   # binaries an executable stack and make thread creation fail under MemoryDenyWriteExecute
-  env.CGO_LDFLAGS =
-    "-lcrypto-awslc -lzstd" + lib.optionalString stdenv.hostPlatform.isElf " -Wl,-z,noexecstack";
+  env.CGO_LDFLAGS = toString ([
+    "-lcrypto-awslc"
+    "-lzstd"
+  ] ++ lib.optionals stdenv.hostPlatform.isElf [
+    "-Wl,-z,noexecstack"
+  ]);
 
   ldflags = [
     "-s"
