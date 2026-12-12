From: "Josha Ahern" <joshainglis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] postgresqlPackages.postgis: 3.6.4 -> 3.7.0
Date: Sat, 12 Dec 2026 01:50:07 +0000
Message-ID: <601126.patch.1ee111f67d96@nixpkgs.nixlore.dev>
In-Reply-To: <601126@nixpkgs.nixlore.dev>
References: <601126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601126/commits/1ee111f67d96240db139681daec41eebedc195d5
X-GitHub-Login: joshainglis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212015007.4yNyiQ-NeMGYxvFRKA-Pf73ihp6RKweLsUqVuIoDOHI@z>

Changelog: https://postgis.net/2026/10/PostGIS-3.7.0/
Assisted-by: OpenAI Codex (GPT-6)
---
 doc/release-notes/rl-2705.section.md        | 6 ++++++
 pkgs/servers/sql/postgresql/ext/postgis.nix | 8 ++++----
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1b1c2041eac5..d4043f9009a4 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -19,6 +19,12 @@
   It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
 
+- `postgresqlPackages.postgis` has been updated from 3.6.4 to [3.7.0](https://postgis.net/2026/10/PostGIS-3.7.0/).
+  PostGIS no longer bundles `address_standardizer`, `address_standardizer_data_us` or `postgis_tiger_geocoder`.
+  If your databases use these extensions, install them separately before upgrading.
+  Topology building functions now treat a tolerance of `0` as zero.
+  Pass `-1` to use the topology's precision.
+
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
index f41498fc1af1..fbd2ffb69d84 100644
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ b/pkgs/servers/sql/postgresql/ext/postgis.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   gdalMinimal,
   geos,
+  gmp,
   jitSupport,
   json_c,
   lib,
@@ -14,7 +15,6 @@
   libxml2,
   libxslt,
   llvm,
-  pcre2,
   perl,
   pkg-config,
   postgresql,
@@ -35,7 +35,7 @@ let
 in
 postgresqlBuildExtension (finalAttrs: {
   pname = "postgis";
-  version = "3.6.4";
+  version = "3.7.0";
 
   outputs = [
     "out"
@@ -46,16 +46,16 @@ postgresqlBuildExtension (finalAttrs: {
     owner = "postgis";
     repo = "postgis";
     tag = finalAttrs.version;
-    hash = "sha256-ZRBrZ23s0w3noFU6L3Ke9G/Z8d7xGGg3qo/2GPDpbK4=";
+    hash = "sha256-38bL4TdzciqOtwCH3Lbxuz9ZTb6qEmLBrDXujgJ/A5s=";
   };
 
   buildInputs = [
     geos
+    gmp
     proj
     gdal
     json_c
     protobufc
-    pcre2.dev
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin libiconv
   ++ lib.optional withSfcgal sfcgal;
