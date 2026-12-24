From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] ukmm: fix build with zstd 1.6
Date: Thu, 24 Dec 2026 09:41:43 +0000
Message-ID: <606832.patch.8d5dc7e020d3@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/8d5dc7e020d3fb730b8db67eb90c490824e73652
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094143.gKPYdmiakVSPG1OPAbsKkQwYE-wMA9_DdI6Pk9D-Bk4@z>

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit d7e3dd020c2f7728fe5581d5a698e2e404d0c4f8)
---
 pkgs/by-name/uk/ukmm/package.nix    |  7 ++++++-
 pkgs/by-name/uk/ukmm/zstd-1.6.patch | 25 +++++++++++++++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/uk/ukmm/zstd-1.6.patch

diff --git a/pkgs/by-name/uk/ukmm/package.nix b/pkgs/by-name/uk/ukmm/package.nix
index 8abee2cbb242..b9df832c2220 100644
--- a/pkgs/by-name/uk/ukmm/package.nix
+++ b/pkgs/by-name/uk/ukmm/package.nix
@@ -27,7 +27,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-6oScJDuxEfYNfrWL2kakTs3wKNju8mcGb7SozR9berc=";
   };
 
-  cargoHash = "sha256-L55bxQLoeaPELhDhxyYSQBtNs4IYlNPebryhy6SgH6E=";
+  cargoPatches = [
+    # Update zstd-safe to fix the build with zstd 1.6, remove with the next release
+    ./zstd-1.6.patch
+  ];
+
+  cargoHash = "sha256-6gecf7fbA2L5VN3TfRY7YmEA6mdZX4RSAVb3VU6bvyc=";
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/uk/ukmm/zstd-1.6.patch b/pkgs/by-name/uk/ukmm/zstd-1.6.patch
new file mode 100644
index 000000000000..600e69c5c42c
--- /dev/null
+++ b/pkgs/by-name/uk/ukmm/zstd-1.6.patch
@@ -0,0 +1,25 @@
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -7287,18 +7287,18 @@
+ 
+ [[package]]
+ name = "zstd-safe"
+-version = "7.2.4"
++version = "7.4.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "8f49c4d5f0abb602a93fb8736af2a4f4dd9512e36f7f570d66e65ff867ed3b9d"
++checksum = "df2575690b2a3eccad509fe7898cdde32a5afca06a06449ff4dcfb318c7b7281"
+ dependencies = [
+  "zstd-sys",
+ ]
+ 
+ [[package]]
+ name = "zstd-sys"
+-version = "2.0.16+zstd.1.5.7"
++version = "2.2.0+zstd.1.6.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "91e19ebc2adc8f83e43039e79776e3fda8ca919132d68a1fed6a5faca2683748"
++checksum = "c3f4089cda6dda4dc43c43dd9f8964140064fd2f752f3da46c3a483c3c175160"
+ dependencies = [
+  "bindgen",
+  "cc",
