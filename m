From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rqlite: 10.9.1 -> 10.10.2
Date: Mon, 21 Dec 2026 05:25:50 +0000
Message-ID: <605347.patch.26f07bc1d087@nixpkgs.nixlore.dev>
In-Reply-To: <605347@nixpkgs.nixlore.dev>
References: <605347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605347/commits/26f07bc1d08752dc842ced1cbdd9827b7516a270
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 doc/release-notes/rl-2705.section.md | 3 +++
 pkgs/by-name/rq/rqlite/package.nix   | 9 +++++----
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 9638d0ec3e0a..5ea86583cf7e 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -21,6 +21,9 @@
 
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
+- When upgrading a `rqlite` cluster to 10.10, pause writes that use `RANDOM()` or `RANDOMBLOB()` until all nodes are upgraded.
+  [Older nodes ignore the random seed](https://github.com/rqlite/rqlite/blob/v10.10.2/SPECS/PIN_RANDOM.md#upgrades), so replicas can store different values for the same write.
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
diff --git a/pkgs/by-name/rq/rqlite/package.nix b/pkgs/by-name/rq/rqlite/package.nix
index 63caf36177d4..04596250c4ac 100644
--- a/pkgs/by-name/rq/rqlite/package.nix
+++ b/pkgs/by-name/rq/rqlite/package.nix
@@ -14,16 +14,16 @@ buildGo127Module (
     __structuredAttrs = true;
 
     pname = "rqlite";
-    version = "10.9.1";
+    version = "10.10.2";
 
     src = fetchFromGitHub {
       owner = "rqlite";
       repo = "rqlite";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-74i8dbOdrSSU2OrHqYIr2p+ptN4Nqhfcl88agoN34R0=";
+      hash = "sha256-WH9c7zMAkmAznvY/B79nNBQ29jZcesyyhbGGO8mWPo8=";
     };
 
-    vendorHash = "sha256-A4v0lzNRJSk5GX1Bti7fnDMATcvhNoVBFNfFPz0ACoQ=";
+    vendorHash = "sha256-Gczo8uSKiClOwIjg+3rDkqz4Raljy8wyb4bTegKZZ5I=";
 
     subPackages = [
       "cmd/rqlite"
@@ -41,7 +41,8 @@ buildGo127Module (
       "-X ${cmdPackage}.Buildtime=1970-01-01T00:00:00Z"
     ];
 
-    doCheck = true;
+    # The backup tests start a local HTTP server.
+    __darwinAllowLocalNetworking = finalAttrs.finalPackage.doCheck;
 
     meta = {
       description = "Lightweight, fault-tolerant, distributed relational database built on SQLite";
