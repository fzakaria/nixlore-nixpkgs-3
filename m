From: "Angelos Stylianidis" <agathangelos.stylianidis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] snarkos: 2.2.7 -> 5.1.1
Date: Fri, 01 Jan 2027 23:56:28 +0000
Message-ID: <610364.patch.aab32cf478d0@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/aab32cf478d0e7e2ccb02f0be94eb791cba48b0f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-remove-update-subcommand.patch       | 44 +++++++++
 pkgs/by-name/sn/snarkos/package.nix           | 91 +++++++++++--------
 2 files changed, 96 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/sn/snarkos/0001-remove-update-subcommand.patch

diff --git a/pkgs/by-name/sn/snarkos/0001-remove-update-subcommand.patch b/pkgs/by-name/sn/snarkos/0001-remove-update-subcommand.patch
new file mode 100644
index 000000000000..4409cc662567
--- /dev/null
+++ b/pkgs/by-name/sn/snarkos/0001-remove-update-subcommand.patch
@@ -0,0 +1,44 @@
+diff --git i/cli/src/commands/update.rs w/cli/src/commands/update.rs
+--- i/cli/src/commands/update.rs
++++ w/cli/src/commands/update.rs
+@@ -13,8 +13,6 @@
+ // See the License for the specific language governing permissions and
+ // limitations under the License.
+ 
+-use crate::helpers::Updater;
+-
+ use anyhow::Result;
+ use clap::Parser;
+ 
+@@ -35,30 +33,6 @@ pub struct Update {
+ impl Update {
+     /// Update snarkOS.
+     pub fn parse(self) -> Result<String> {
+-        match self.list {
+-            true => match Updater::show_available_releases() {
+-                Ok(output) => Ok(output),
+-                Err(error) => Ok(format!("Failed to list the available versions of snarkOS\n{error}\n")),
+-            },
+-            false => {
+-                let result = Updater::update_to_release(!self.quiet, self.version);
+-                if !self.quiet {
+-                    match result {
+-                        Ok(status) => {
+-                            if status.is_up_to_date() {
+-                                Ok("\nsnarkOS is already on the latest version".to_string())
+-                            } else if status.is_updated() {
+-                                Ok(format!("\nsnarkOS has updated to version {}", status.version()))
+-                            } else {
+-                                Ok(String::new())
+-                            }
+-                        }
+-                        Err(e) => Ok(format!("\nFailed to update snarkOS to the latest version\n{e}\n")),
+-                    }
+-                } else {
+-                    Ok(String::new())
+-                }
+-            }
+-        }
++        Ok("\nSelf update is not supported on Nix.\nPackage must be updated via Nix\n".to_string())
+     }
+ }
diff --git a/pkgs/by-name/sn/snarkos/package.nix b/pkgs/by-name/sn/snarkos/package.nix
index 05c65f771555..4dc06cbb1cf8 100644
--- a/pkgs/by-name/sn/snarkos/package.nix
+++ b/pkgs/by-name/sn/snarkos/package.nix
@@ -1,67 +1,80 @@
 {
-  stdenv,
+  Security ? null,
+  autoPatchelfHook,
+  curl,
+  aws-lc,
   fetchFromGitHub,
   lib,
-  rustPlatform,
-  curl,
-  pkg-config,
+  libgit2,
+  llvmPackages,
+  nix-update-script,
   openssl,
+  pkg-config,
+  rust-jemalloc-sys,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+  zstd,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snarkos";
-  version = "2.2.7";
+  version = "5.1.1";
 
   src = fetchFromGitHub {
     owner = "aleo-labs-protocol";
     repo = "snarkOS";
-    rev = "v${version}";
-    sha256 = "sha256-+z9dgg5HdR+Gomug03gI1zdCU6t4SBHkl1Pxoq69wrc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3p4V1dDXbP8QREcq/VDAkrs90VFfMcoKEr0gk6Zp9zE=";
   };
 
-  cargoHash = "sha256-riUOxmuXDP5+BPSPu5+cLBP43bZxAqvVG/k5kvThSAs=";
+  patches = [
+    ./0001-remove-update-subcommand.patch
+  ];
 
-  # buildAndTestSubdir = "cli";
+  cargoHash = "sha256-2WhFVAs+4d8s2pF+SXx7TqOscjKOoC9rOe0nnTDqPAU=";
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  nativeBuildInputs = [
+    llvmPackages.lld
+  ]
+  ++ (lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
     pkg-config
     rustPlatform.bindgenHook
-  ];
+  ]);
 
-  env = {
-    # Needed to get openssl-sys to use pkg-config.
-    OPENSSL_NO_VENDOR = 1;
-    OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
-    OPENSSL_DIR = "${lib.getDev openssl}";
-
-    # TODO check why rust compilation fails by including the rocksdb from nixpkgs
-    # Used by build.rs in the rocksdb-sys crate. If we don't set these, it would
-    # try to build RocksDB from source.
-    # ROCKSDB_INCLUDE_DIR="${rocksdb}/include";
-    # ROCKSDB_LIB_DIR="${rocksdb}/lib";
-  };
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+  buildInputs = [
+    aws-lc
+    libgit2
+    openssl
+    stdenv.cc.cc.lib
+    zstd
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
+    rust-jemalloc-sys
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Security
     curl
   ];
 
-  # some tests are flaky and some need network access
-  # TODO finish filtering the tests to enable them
-  doCheck = !stdenv.hostPlatform.isLinux;
-  # checkFlags = [
-  #   # tries to make a network access
-  #   "--skip=rpc::rpc::tests::test_send_transaction_large"
-  #   # flaky test
-  #   "--skip=helpers::block_requests::tests::test_block_requests_case_2ca"
-  # ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  nativeCheckInputs = [ openssl ];
+
+  passthru.updateScript = nix-update-script { };
+
+  preCheck = ''
+    export LD_LIBRARY_PATH="${lib.makeLibraryPath [ openssl ]}"
+  '';
 
   meta = {
-    # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
-    broken = true;
     description = "Decentralized Operating System for Zero-Knowledge Applications";
-    homepage = "https://snarkos.org";
+    homepage = "https://github.com/ProvableHQ/snarkOS";
+    changelog = "https://github.com/ProvableHQ/snarkOS/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ happysalada ];
     platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "snarkos";
   };
-}
+})
