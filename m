From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] surrealdb: 3.0.0 -> 3.3.5; surrealdb-surrealkv: 3.0.0 -> 4.0.0
Date: Fri, 06 Nov 2026 22:18:40 +0000
Message-ID: <584181.patch.722131cff6d4@nixpkgs.nixlore.dev>
In-Reply-To: <584181@nixpkgs.nixlore.dev>
References: <584181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584181/commits/722131cff6d48fb42b5dec83a4fc5ba3268dc204
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of the `4.0.0` release, upstream has removed alternative on-disk
storage engines such as rocksdb [1]. surrealdb 4 will automatically
convert underlying data store. However, the better option is to allow
nixpkgs users to update to latest 3.x version (and resolve identified
security issues). Then users can upgrade to `4.x` on their own time
schedule.

* diffs:
    https://github.com/surrealdb/surrealdb/compare/v3.0.0...v3.3.5
    https://github.com/surrealdb/surrealdb/compare/v3.0.0...v4.0.0
* changelogs:
    https://surrealdb.com/releases/3.3
    https://surrealdb.com/releases/4.0#release-4-0-0

* note: no easy way to add a simple warning at evaluation/build time, will
        just use release notes
  ```
    `lib.warnIf` will get blocked by nixpkgs CI
    meta.problems.deprecated also gets blocked by CI
    meta.problems.broken will remove it from evaluation entirely
    and does not accurately represent the problem
  ```

[1] https://surrealdb.com/releases/4.0#4-0-0--one-storage-engine-from-server-to-browser

Supersedes: #492466

The following `security` issues will be resolved after backport is
completed:

Resolves: NixOS/nixpkgs#543958
Resolves: NixOS/nixpkgs#544119
Resolves: NixOS/nixpkgs#544121
Resolves: NixOS/nixpkgs#544120
Resolves: NixOS/nixpkgs#573514
Resolves: NixOS/nixpkgs#583080
---
 .../su/surrealdb-surrealkv/package.nix        | 19 ++++++++++++++-----
 pkgs/by-name/su/surrealdb/package.nix         | 12 ++++++++----
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/su/surrealdb-surrealkv/package.nix b/pkgs/by-name/su/surrealdb-surrealkv/package.nix
index fcbd76ec604d..0ad4dd974cd5 100644
--- a/pkgs/by-name/su/surrealdb-surrealkv/package.nix
+++ b/pkgs/by-name/su/surrealdb-surrealkv/package.nix
@@ -1,7 +1,16 @@
 {
-  _surrealdbPackage,
-  callPackage,
+  fetchFromGitHub,
+
+  surrealdb,
 }:
-callPackage _surrealdbPackage {
-  backend = "surrealkv";
-}
+(surrealdb.override { backend = "surrealkv"; }).overrideAttrs (
+  finalAttrs: previousAttrs: {
+    version = "4.0.0";
+    src = fetchFromGitHub {
+      inherit (previousAttrs.src) owner repo;
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-oUgFCU/k7Eynpw9jT4+9yOp3SKuTZ3zcoCpicq9id9A=";
+    };
+    cargoHash = "sha256-B1Sp4r9QCij6l9aBx56lItaraou5IQNgH1nTfawOZ1c=";
+  }
+)
diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index f12ebd200af6..f5e0c39e8f89 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -2,13 +2,16 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+
+  aws-lc,
   pkg-config,
   openssl,
   rocksdb,
   rust-jemalloc-sys,
-  testers,
   zstd,
+  testers,
   protobuf,
+
   backend ? "rocksdb",
 }:
 let
@@ -20,7 +23,7 @@ assert lib.assertMsg (builtins.elem backend [
 ]) "surrealdb: backend must be one of [ \"rocksdb\" \"surrealkv\" ]";
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = if hasRocksDB then "surrealdb" else "surrealdb-surrealkv";
-  version = "3.0.0";
+  version = "3.3.5";
 
   __structuredAttrs = true;
 
@@ -28,10 +31,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "surrealdb";
     repo = "surrealdb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KDVc5BTkJ5OwxANeXOBnerJihnKU6y72Dw8h1ARcj3U=";
+    hash = "sha256-Wsv/cs1CDcJgGNX0GaOQkMgQ8yD+u44kw/WfQUPlwQ4=";
   };
 
-  cargoHash = "sha256-yemnwhcC5CsQgO29Qiau39QAVbGnrNsOG1dNen987HM=";
+  cargoHash = "sha256-ESfY5tdilbC1Ix6fjjxLyuwl5fsgrBkAJqY36RLZ/tc=";
 
   # Upstream hard-codes `aarch64-linux-gnu-gcc` in `.cargo/config.toml`.
   # Remove it so Cargo uses nixpkgs' wrapped C toolchain instead.
@@ -66,6 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
     rust-jemalloc-sys
     zstd
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3da295ba8666..e6ef4f8c1ea9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6593,8 +6593,6 @@ with pkgs;
     }
   );
 
-  _surrealdbPackage = ../by-name/su/surrealdb/package.nix;
-
   icingaweb2 = callPackage ../servers/icingaweb2 { };
   icingaweb2Modules = recurseIntoAttrs {
     theme-april = callPackage ../servers/icingaweb2/theme-april { };
