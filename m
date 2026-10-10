From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gitBootstrap: init from gitMinimal
Date: Sat, 10 Oct 2026 20:49:53 +0000
Message-ID: <572595.patch.77eb18b5af13@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595/commits/77eb18b5af137dc580c8ce1976b462eef9e7dc03
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes a copy of gitMinimal just for the bootstrap. Unlike gitMininmal,
gitBoostrap should never become a runtime dependency. See in later
commits how making that distinction helps.

gitBootstrap has the same store path as gitMinimal today, so this commit
causes no rebuild.

Assisted-by: Claude Code (claude-fable-5-2)
---
 .../build-support/rust/fetch-cargo-vendor.nix |  4 +--
 pkgs/by-name/gi/gitBootstrap/package.nix      | 26 +++++++++++++++++++
 .../python-modules/hatch-vcs/default.nix      |  4 +--
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 31 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/gi/gitBootstrap/package.nix

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 24cdd60d575e..2085fa2a78dc 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -5,7 +5,7 @@
   writers,
   python3Packages,
   cargo,
-  gitMinimal,
+  gitBootstrap,
   nix-prefetch-git,
   cacert,
 }:
@@ -23,7 +23,7 @@ let
   } (builtins.readFile ./replace-workspace-values.py);
 
   nix-prefetch-git' = nix-prefetch-git.override {
-    git = gitMinimal;
+    git = gitBootstrap;
     # break loop of nix-prefetch-git -> git-lfs -> asciidoctor -> ruby (yjit) -> fetchCargoVendor -> nix-prefetch-git
     # Cargo does not currently handle git-lfs: https://github.com/rust-lang/cargo/issues/9692
     git-lfs = null;
diff --git a/pkgs/by-name/gi/gitBootstrap/package.nix b/pkgs/by-name/gi/gitBootstrap/package.nix
new file mode 100644
index 000000000000..55afa8ecde3d
--- /dev/null
+++ b/pkgs/by-name/gi/gitBootstrap/package.nix
@@ -0,0 +1,26 @@
+{
+  git,
+  stdenv,
+  buildPackages,
+  curl,
+  curlMinimal,
+  ...
+}@args:
+git.override (
+  {
+    withManual = false;
+    osxkeychainSupport = false;
+    pythonSupport = false;
+    perlSupport = false;
+    rustSupport = false; # Needed for bootstrap
+    withpcre2 = false;
+    cargo = buildPackages.cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle`
+    curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
+  }
+  // removeAttrs args [
+    "git"
+    "cargo"
+    "curl"
+    "curlMinimal"
+  ]
+)
diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
index 8e96371db704..ed728610675a 100644
--- a/pkgs/development/python-modules/hatch-vcs/default.nix
+++ b/pkgs/development/python-modules/hatch-vcs/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
-  gitMinimal,
+  gitBootstrap,
   hatchling,
   setuptools-scm,
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   inherit doCheck;
 
   nativeCheckInputs = [
-    gitMinimal
+    gitBootstrap
     pytestCheckHook
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2623358048c0..296befa5d073 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -450,7 +450,7 @@ with pkgs;
 
   fetchgit =
     (callPackage ../build-support/fetchgit {
-      git = buildPackages.gitMinimal;
+      git = buildPackages.gitBootstrap;
       cacert = buildPackages.cacert;
       git-lfs = buildPackages.git-lfs;
     })
