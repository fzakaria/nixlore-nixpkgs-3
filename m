From: "Peter Kolloch" <info@eigenvalue.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildRustCrate: set CARGO_CFG_TARGET_HAS_ATOMIC
Date: Sat, 19 Dec 2026 16:33:03 +0000
Message-ID: <604722.patch.108880272973@nixpkgs.nixlore.dev>
In-Reply-To: <604722@nixpkgs.nixlore.dev>
References: <604722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604722/commits/1088802729738c6058897e6407eabe112c2e52d7
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../rust/build-rust-crate/configure-crate.nix |  3 +
 .../rust/build-rust-crate/test/default.nix    | 66 +++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
index 6d7b530454d9..4d4e6dd48cc5 100644
--- a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
@@ -149,6 +149,9 @@ in
   export CARGO_CFG_TARGET_FAMILY="unix"
   export CARGO_CFG_UNIX=1
   export CARGO_CFG_TARGET_ENV=${stdenv.hostPlatform.rust.platform.env}
+  ${lib.optionalString (stdenv.hostPlatform.rust.platform.target-has-atomic != [ ]) ''
+    export CARGO_CFG_TARGET_HAS_ATOMIC=${lib.concatStringsSep "," stdenv.hostPlatform.rust.platform.target-has-atomic}
+  ''}
   export CARGO_CFG_TARGET_ENDIAN=${
     if stdenv.hostPlatform.parsed.cpu.significantByte.name == "littleEndian" then "little" else "big"
   }
diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
index c7fe6f461d01..d0287eff7cb3 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/default.nix
@@ -1089,6 +1089,72 @@ rec {
         ];
       };
 
+      crateWasm32TargetHasAtomic = assertOutputs {
+        name = "wasm32-crate-target-has-atomic";
+        mkCrate = mkCrate pkgsCross.wasm32-unknown-none.buildRustCrate;
+        crateArgs = {
+          crateName = "wasm32-crate-target-has-atomic";
+          crateBin = [ { name = "wasm32-crate-target-has-atomic"; } ];
+          src = symlinkJoin {
+            name = "wasm32-crate-target-has-atomic-sources";
+            paths = [
+              (mkFile "build.rs" ''
+                fn main() {
+                  assert_eq!(
+                    std::env::var("CARGO_CFG_TARGET_HAS_ATOMIC"),
+                    Ok("8,16,32,64,ptr".to_string())
+                  );
+                }
+              '')
+              (mkFile "src/main.rs" ''
+                use std::env;
+                #[cfg(all(target_has_atomic = "64", target_has_atomic = "ptr", not(target_has_atomic = "128")))]
+                fn main() {
+                  let name: String = env::args().nth(0).unwrap();
+                  println!("executed {}", name);
+                }
+              '')
+            ];
+          };
+        };
+        expectedFiles = [
+          "./bin/wasm32-crate-target-has-atomic.wasm"
+        ];
+      };
+
+      crateGnu64TargetHasAtomic = assertOutputs {
+        name = "gnu64-crate-target-has-atomic";
+        mkCrate = mkCrate pkgsCross.gnu64.buildRustCrate;
+        crateArgs = {
+          crateName = "gnu64-crate-target-has-atomic";
+          crateBin = [ { name = "gnu64-crate-target-has-atomic"; } ];
+          src = symlinkJoin {
+            name = "gnu64-crate-target-has-atomic-sources";
+            paths = [
+              (mkFile "build.rs" ''
+                fn main() {
+                  assert_eq!(
+                    std::env::var("CARGO_CFG_TARGET_HAS_ATOMIC"),
+                    Ok("8,16,32,64,ptr".to_string())
+                  );
+                }
+              '')
+              (mkFile "src/main.rs" ''
+                use std::env;
+                #[cfg(all(target_has_atomic = "64", target_has_atomic = "ptr", not(target_has_atomic = "128")))]
+                fn main() {
+                  let name: String = env::args().nth(0).unwrap();
+                  println!("executed {}", name);
+                }
+              '')
+            ];
+          };
+        };
+        expectedFiles = [
+          "./bin/gnu64-crate-target-has-atomic"
+        ];
+      };
+
       brotliTest =
         let
           pkg = brotliCrates.brotli_2_5_0 { };
