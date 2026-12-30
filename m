From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.amiberry: init at 8.6.1
Date: Wed, 30 Dec 2026 12:53:48 +0000
Message-ID: <609416.patch.1adb972ced57@nixpkgs.nixlore.dev>
In-Reply-To: <609416@nixpkgs.nixlore.dev>
References: <609416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609416/commits/1adb972ced57d6834ad933b4f0b379496a195cba
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/amiberry.nix    | 41 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/amiberry.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/amiberry.nix b/pkgs/by-name/li/libretroPackages/cores/amiberry.nix
new file mode 100644
index 000000000000..b27622b25bd1
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/amiberry.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  nix-update-script,
+  nlohmann_json,
+  pkg-config,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "amiberry";
+  version = "8.6.1";
+
+  src = fetchFromGitHub {
+    owner = "BlitterStudio";
+    repo = "amiberry";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SMfCwyssdRbuVqsm+nrNMup9YgJ+fmCKLAUxhwF+tzA=";
+    fetchSubmodules = true;
+  };
+
+  # Don't embed the build date
+  postPatch = ''
+    substituteInPlace libretro/Makefile \
+      --replace-fail '$(shell date ' '$(shell date -u -d @$(SOURCE_DATE_EPOCH) '
+  '';
+
+  extraNativeBuildInputs = [ pkg-config ];
+
+  makefile = "Makefile";
+  makeFlags = [ "NLOHMANN_JSON_INCLUDE=${nlohmann_json}/include" ];
+  preBuild = "cd libretro";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Port of Amiberry to libretro";
+    homepage = "https://github.com/BlitterStudio/amiberry";
+    changelog = "https://github.com/BlitterStudio/amiberry/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 90d9b0a125b9..076d3959264e 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -6,6 +6,8 @@
 lib.makeScope newScope (self: {
   mkLibretroCore = self.callPackage ./mkLibretroCore.nix { };
 
+  amiberry = self.callPackage ./cores/amiberry.nix { };
+
   applewin = self.callPackage ./cores/applewin.nix { };
 
   atari800 = self.callPackage ./cores/atari800.nix { };
