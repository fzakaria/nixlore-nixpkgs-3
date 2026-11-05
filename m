From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] libretro.ymir: init at 0-unstable-2026-12-26
Date: Thu, 05 Nov 2026 21:30:39 +0000
Message-ID: <583792.patch.2ddcbde5a8da@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/2ddcbde5a8da21c6b4139526a8acdcbc01757abe
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/ymir.nix        | 41 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/ymir.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/ymir.nix b/pkgs/by-name/li/libretroPackages/cores/ymir.nix
new file mode 100644
index 000000000000..cdc96043261d
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/ymir.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  mkLibretroCore,
+  unstableGitUpdater,
+}:
+mkLibretroCore {
+  core = "ymir";
+  version = "0-unstable-2026-12-26";
+
+  src = fetchFromGitHub {
+    owner = "warmenhoven";
+    repo = "Emir";
+    rev = "046041709557efcb1b718461e9c164d331fdd994";
+    fetchSubmodules = true;
+    hash = "sha256-v2lgJS7TT3ODGG7ajUfd4NUhGvRaYT6awoor0AjyJpQ=";
+  };
+
+  extraNativeBuildInputs = [ cmake ];
+  makefile = "Makefile";
+  cmakeFlags = [
+    # Same options as upstream's libretro builds
+    (lib.cmakeBool "Ymir_DEV_BUILD" false)
+    (lib.cmakeBool "Ymir_ENABLE_GPU_API" false)
+    (lib.cmakeBool "Ymir_ENABLE_LIBRETRO" true)
+  ];
+  postBuild = "cd apps/ymir-libretro";
+
+  # The libretro core only exists on this branch
+  passthru.updateScript = unstableGitUpdater {
+    branch = "libretro";
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Port of Ymir to libretro";
+    homepage = "https://github.com/warmenhoven/Emir";
+    license = lib.licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index def23308ae76..9a8d25a36aff 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -268,4 +268,6 @@ lib.makeScope newScope (self: {
   x1 = self.callPackage ./cores/x1.nix { };
 
   yabause = self.callPackage ./cores/yabause.nix { };
+
+  ymir = self.callPackage ./cores/ymir.nix { };
 })
