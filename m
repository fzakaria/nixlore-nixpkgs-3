From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargoSetupHook: set frame pointers through NIX_RUSTFLAGS
Date: Thu, 17 Dec 2026 22:32:08 +0000
Message-ID: <603979.patch.92e62b9f09ee@nixpkgs.nixlore.dev>
In-Reply-To: <603979@nixpkgs.nixlore.dev>
References: <603979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603979/commits/92e62b9f09eebf894361111fc5a498a2145e4d87
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/build-support/rust/hooks/cargo-setup-hook.sh | 2 ++
 pkgs/build-support/rust/hooks/default.nix         | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 6cafeef0e3d1..9297a9f43141 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -158,6 +158,8 @@ cargoSetupBuildJobs() {
 
 postUnpackHooks+=(cargoSetupBuildJobs)
 
+export NIX_RUSTFLAGS+=" @nixRustflags@"
+
 if [[ -z "${dontCargoUseSystemLibs-}" ]]; then
   preConfigureHooks+=(cargoUseSystemLibs)
 fi
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 45dda1fd0dce..ee07da87ddbd 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -99,10 +99,17 @@
         + ''
           [target."${stdenv.hostPlatform.rust.rustcTarget}"]
           "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+        ''
+        + lib.optionalString (stdenv.hostPlatform.config != stdenv.targetPlatform.config) ''
           "rustflags" = [ ${
             lib.optionalString (!stdenv.hostPlatform.isx86_32) ''"-Cforce-frame-pointers=yes"''
           } ]
         '';
+
+      # Use the rustc wrapper so native builds keep their build.rustflags
+      nixRustflags = lib.optionalString (
+        stdenv.hostPlatform.config == stdenv.targetPlatform.config && !stdenv.hostPlatform.isx86_32
+      ) "-Cforce-frame-pointers=yes";
     };
 
     passthru.tests = {
