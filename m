From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] nushell: fix tests with cargo 1.100
Date: Sat, 12 Dec 2026 15:19:30 +0000
Message-ID: <601400.patch.2c1feed32d4e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/2c1feed32d4ef85c62e4298c448a2056e8caae94
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151930.UVItpld4GH61ADY7f7-e2g_DLfDYN3IIrX4w3IiN3k0@z>

---
 pkgs/by-name/nu/nushell/cargo-1.100.patch | 12 ++++++++++++
 pkgs/by-name/nu/nushell/package.nix       |  5 +++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell/cargo-1.100.patch

diff --git a/pkgs/by-name/nu/nushell/cargo-1.100.patch b/pkgs/by-name/nu/nushell/cargo-1.100.patch
new file mode 100644
index 000000000000..884371cbd04e
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/cargo-1.100.patch
@@ -0,0 +1,12 @@
+diff --git a/crates/nu-test-support/build.rs b/crates/nu-test-support/build.rs
+index fb5711ea0..1b736e9c1 100644
+--- a/crates/nu-test-support/build.rs
++++ b/crates/nu-test-support/build.rs
+@@ -24,6 +24,7 @@ static TARGET_LIST: LazyLock<Vec<String>> = LazyLock::new(|| {
+ fn extract_build_profile_and_target() {
+     let mut components = OUT_DIR.components().rev();
+     let _out = components.next().expect("has `out` dir");
++    let _hash = components.next().expect("has hash dir");
+     let _crate = components.next().expect("has dir for crate");
+     let _build = components.next().expect("has `build` dir");
+     let profile = components.next().expect("has profile dir");
diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index a3b25a783241..8857bdff727b 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -35,6 +35,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-+lA9T0Wa/K50qCfyGFdNlEmCZWCeBk8KcxIvDCKk2no=";
   };
 
+  patches = [
+    # https://github.com/nushell/nushell/issues/19862
+    ./cargo-1.100.patch
+  ];
+
   cargoHash = "sha256-0t1ubpyPiXucUlJ+Nwu2u3LZ15GtX6mF2kMy9HkbClw=";
 
   nativeBuildInputs = [
