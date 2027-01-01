From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] surrealdb: 3.0.0 -> 3.3.5; surrealdb-surrealkv: 3.0.0 -> 4.0.2
Date: Fri, 01 Jan 2027 09:53:32 +0000
Message-ID: <610097.patch.a2be39b0f671@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/a2be39b0f6716db395e4130edea934033f1ce5a0
X-GitHub-Login: DerDennisOP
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
    https://github.com/surrealdb/surrealdb/compare/v3.0.0...v4.0.2
* changelogs:
    https://surrealdb.com/releases/3.3
    https://surrealdb.com/changelog/surrealdb/4.0.2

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
Resolves: NixOS/nixpkgs#594104
(cherry picked from commit 667b4bf29ebd5db226748d3257d7b8838ab93003)
---
 .../su/surrealdb-surrealkv/package.nix        | 19 ++++++++++++++-----
 pkgs/by-name/su/surrealdb/package.nix         | 15 ++++++++++-----
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/su/surrealdb-surrealkv/package.nix b/pkgs/by-name/su/surrealdb-surrealkv/package.nix
index fcbd76ec604d..c036e9e31023 100644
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
+    version = "4.0.2";
+    src = fetchFromGitHub {
+      inherit (previousAttrs.src) owner repo;
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-xHSDT7UCWcv4KdVpDyPGoxlwCY6XecfxgBsRoMnZE+k=";
+    };
+    cargoHash = "sha256-GuFirWm1n+GUWFv9UgFElnThL4KV1K17udspXGJxjvY=";
+  }
+)
diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index f12ebd200af6..f6209730d578 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -2,16 +2,20 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+
+  aws-lc,
   pkg-config,
   openssl,
-  rocksdb,
   rust-jemalloc-sys,
-  testers,
+  surrealdb-rocksdb,
   zstd,
+  testers,
   protobuf,
+
   backend ? "rocksdb",
 }:
 let
+  rocksdb = surrealdb-rocksdb;
   hasRocksDB = backend == "rocksdb";
 in
 assert lib.assertMsg (builtins.elem backend [
@@ -20,7 +24,7 @@ assert lib.assertMsg (builtins.elem backend [
 ]) "surrealdb: backend must be one of [ \"rocksdb\" \"surrealkv\" ]";
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = if hasRocksDB then "surrealdb" else "surrealdb-surrealkv";
-  version = "3.0.0";
+  version = "3.3.5";
 
   __structuredAttrs = true;
 
@@ -28,10 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
@@ -66,6 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
     rust-jemalloc-sys
     zstd
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1832062839d..d0a13582d7e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6697,8 +6697,6 @@ with pkgs;
     }
   );
 
-  _surrealdbPackage = ../by-name/su/surrealdb/package.nix;
-
   icingaweb2 = callPackage ../servers/icingaweb2 { };
   icingaweb2Modules = recurseIntoAttrs {
     theme-april = callPackage ../servers/icingaweb2/theme-april { };
