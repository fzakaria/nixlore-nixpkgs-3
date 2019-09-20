From: "Shell Turner" <shell@alterednarrative.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: fix merging feature flags
Date: Fri, 20 Sep 2019 22:14:26 +0000
Message-ID: <69170.patch.24a37ae11068@nixpkgs.nixlore.dev>
In-Reply-To: <69170@nixpkgs.nixlore.dev>
References: <69170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69170/commits/24a37ae11068c9e67ef4b6873eb230db49b883e4
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo features are always enabled if at least one crate enables them in
a dependency. Previously, updateFeatures would incorrectly allow a
crate to disable a feature that had been enabled by another crate. By
replacing recursiveUpdate with a new function mergeFeatures, once a
feature has been enabled, it cannot be disabled, matching the behaviour
of Cargo.
---
 pkgs/build-support/rust/build-rust-crate/helpers.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/helpers.nix b/pkgs/build-support/rust/build-rust-crate/helpers.nix
index 14d997b2d5cf..fc90f02c3f86 100644
--- a/pkgs/build-support/rust/build-rust-crate/helpers.nix
+++ b/pkgs/build-support/rust/build-rust-crate/helpers.nix
@@ -1,9 +1,16 @@
 {stdenv, lib}:
+let mergeFeatures =
+  with lib;
+  zipAttrsWith (key: values:
+    if isAttrs (head values)
+    then mergeFeatures values
+    else any id values);
+in
 {
   kernel = stdenv.hostPlatform.parsed.kernel.name;
   abi = stdenv.hostPlatform.parsed.abi.name;
   cpu = stdenv.hostPlatform.parsed.cpu.name;
-   updateFeatures = f: up: functions: builtins.deepSeq f (lib.lists.foldl' (features: fun: fun features) (lib.attrsets.recursiveUpdate f up) functions);
+   updateFeatures = f: up: functions: builtins.deepSeq f (lib.lists.foldl' (features: fun: fun features) (mergeFeatures [ f up ]) functions);
    mapFeatures = features: map (fun: fun { features = features; });
    mkFeatures = feat: lib.lists.foldl (features: featureName:
      if feat.${featureName} or false then
