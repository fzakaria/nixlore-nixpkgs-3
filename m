From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-findutils: fix build
Date: Tue, 29 Dec 2026 01:15:36 +0000
Message-ID: <608761.patch.407623ee4c7b@nixpkgs.nixlore.dev>
In-Reply-To: <608761@nixpkgs.nixlore.dev>
References: <608761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608761/commits/407623ee4c7b757b0c2d72ef1b176adae8a952e2
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-findutils/package.nix      |  4 ++++
 .../uu/uutils-findutils/testing-commandline.diff  | 15 +++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/uu/uutils-findutils/testing-commandline.diff

diff --git a/pkgs/by-name/uu/uutils-findutils/package.nix b/pkgs/by-name/uu/uutils-findutils/package.nix
index 399e57da48ad..4951b439e8b1 100644
--- a/pkgs/by-name/uu/uutils-findutils/package.nix
+++ b/pkgs/by-name/uu/uutils-findutils/package.nix
@@ -19,6 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-WtPo8gRg1OnBhde8cvHMVCNJ9HPCUQ6nQUNpeQVMHjo=";
   };
 
+  patches = [
+    ./testing-commandline.diff
+  ];
+
   cargoHash = "sha256-+0haTOFy/QUI4jCedqyX7rCrpjSWutTSdLHKN1aLYdk=";
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/uu/uutils-findutils/testing-commandline.diff b/pkgs/by-name/uu/uutils-findutils/testing-commandline.diff
new file mode 100644
index 000000000000..b9f69167d493
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-findutils/testing-commandline.diff
@@ -0,0 +1,15 @@
+diff --git a/tests/common/test_helpers.rs b/tests/common/test_helpers.rs
+index a1cf9d8..32ca2d2 100644
+--- a/tests/common/test_helpers.rs
++++ b/tests/common/test_helpers.rs
+@@ -71,6 +71,10 @@ impl Dependencies for FakeDependencies {
+ }
+ 
+ pub fn path_to_testing_commandline() -> String {
++    if let Some(path) = option_env!("CARGO_BIN_EXE_testing-commandline") {
++        return path.to_string();
++    }
++
+     let mut path_to_use = env::current_exe()
+         // this will be something along the lines of /my/homedir/findutils/target/debug/deps/findutils-5532804878869ef1
+         .expect("can't find path of this executable")
