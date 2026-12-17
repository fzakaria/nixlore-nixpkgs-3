From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sssd: fix CVE-2026-146567
Date: Thu, 17 Dec 2026 14:56:13 +0000
Message-ID: <603805.patch.f8eba976edb4@nixpkgs.nixlore.dev>
In-Reply-To: <603805@nixpkgs.nixlore.dev>
References: <603805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603805/commits/f8eba976edb49c6defdb2ea70ccc186a717683e6
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream fix to default to fully qualified user and group
names for id_provider = idp. This prevents Entra ID groups from
matching privileged local groups by name under the default settings.

Upstream: https://github.com/SSSD/sssd/pull/9804
Related: https://github.com/NixOS/nixpkgs/issues/603751
Assisted-by: omp (GPT-6.3 Astra)
---
 doc/release-notes/rl-2705.section.md | 3 +++
 pkgs/by-name/ss/sssd/package.nix     | 8 ++++++++
 2 files changed, 11 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..d77de95fcb29 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -21,6 +21,9 @@
 
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
+- `sssd` now requires fully qualified user and group names by default for domains with `id_provider = idp` to fix CVE-2026-146567.
+  Use `user@domain` for logins and `group@domain` in access rules, where `domain` is the SSSD domain name.
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
index 2946772f76cf..bc90d60095cc 100644
--- a/pkgs/by-name/ss/sssd/package.nix
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   autoreconfHook,
   makeWrapper,
   adcli,
@@ -79,6 +80,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Default to fully qualified IdP names to avoid collisions with local groups.
+    (fetchpatch2 {
+      name = "CVE-2026-146567.patch";
+      url = "https://github.com/SSSD/sssd/commit/2f21b5ea17a0f56b180f15fe2891cc9b21397fc2.patch?full_index=1";
+      hash = "sha256-2VH+uKVctbAS5024UCAYafbJRtxA6L6h1+eFJfUWKWw=";
+    })
+
     # Keep in mind to check /src/external/pac_responder.m4 for Kerberos compatibility before update Kerberos !!!
     # Fix Kerberos Support version for PAC responder
     #./fix-kerberos-version.patch
