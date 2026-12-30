From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.boytacean: init at 0.16.1
Date: Wed, 30 Dec 2026 16:23:28 +0000
Message-ID: <609489.patch.5b6528155e96@nixpkgs.nixlore.dev>
In-Reply-To: <609489@nixpkgs.nixlore.dev>
References: <609489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609489/commits/5b6528155e96d4bf42f59a8c71e203ec2a84ec4c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/boytacean.nix   | 53 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/boytacean.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/boytacean.nix b/pkgs/by-name/li/libretroPackages/cores/boytacean.nix
new file mode 100644
index 000000000000..73d888ade217
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/boytacean.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  cargo,
+  fetchFromGitHub,
+  mkLibretroCore,
+  nix-update-script,
+  rustPlatform,
+  rustc,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "boytacean";
+  version = "0.16.1";
+
+  src = fetchFromGitHub {
+    owner = "joamag";
+    repo = "boytacean";
+    tag = finalAttrs.version;
+    hash = "sha256-4zNlyzE8bidNuc/sefRobWTkFWuzAYisBDoSfjRGK0M=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-/to4SHwXJJK7LbEJa1qlrwv3InQdHicjtKfKpLz+CqM=";
+  };
+
+  extraNativeBuildInputs = [
+    cargo
+    rustPlatform.cargoBuildHook
+    rustPlatform.cargoCheckHook
+    rustPlatform.cargoSetupHook
+    rustc
+  ];
+
+  buildAndTestSubdir = "frontends/libretro";
+  cargoBuildType = "release";
+  cargoCheckType = "release";
+  doCheck = true;
+
+  postBuild = ''
+    mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/libboytacean_libretro${stdenv.hostPlatform.extensions.sharedLibrary} \
+      boytacean_libretro${stdenv.hostPlatform.extensions.sharedLibrary}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Game Boy, Game Boy Color and Game Boy Advance emulator core for libretro";
+    homepage = "https://github.com/joamag/boytacean";
+    changelog = "https://github.com/joamag/boytacean/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 519697a56edc..416a16c5dd2a 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -42,6 +42,8 @@ lib.makeScope newScope (self: {
 
   bluemsx = self.callPackage ./cores/bluemsx.nix { };
 
+  boytacean = self.callPackage ./cores/boytacean.nix { };
+
   bsnes = self.callPackage ./cores/bsnes.nix { };
 
   bsnes-hd = self.callPackage ./cores/bsnes-hd.nix { };
