From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.wasm4: init at 0-unstable-2026-12-26
Date: Sun, 27 Dec 2026 12:16:40 +0000
Message-ID: <608024.patch.3dce8375e5a0@nixpkgs.nixlore.dev>
In-Reply-To: <608024@nixpkgs.nixlore.dev>
References: <608024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608024/commits/3dce8375e5a0b09539f796d45d6241001885d2a2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/wasm4.nix       | 39 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/wasm4.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/wasm4.nix b/pkgs/by-name/li/libretroPackages/cores/wasm4.nix
new file mode 100644
index 000000000000..14bad74714a5
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/wasm4.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "wasm4";
+  version = "0-unstable-2026-12-26";
+
+  src = fetchFromGitHub {
+    owner = "aduros";
+    repo = "wasm4";
+    rev = "912008e790966f6302c95e352f465b602c5c6fd5";
+    hash = "sha256-IhVmVs0ArgbNCLOUcl3/jA/ri991eKtCjz+Zg2lW5aI=";
+    fetchSubmodules = true;
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/runtimes/native";
+
+  # Otherwise read with git rev-parse, the core reports "unknown"
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '"unknown"' '"${lib.substring 0 7 finalAttrs.src.rev}"'
+  '';
+
+  extraNativeBuildInputs = [ cmake ];
+  makefile = "Makefile";
+  cmakeFlags = [ (lib.cmakeBool "LIBRETRO" true) ];
+
+  meta = {
+    description = "WASM-4 fantasy console core for libretro";
+    homepage = "https://github.com/aduros/wasm4";
+    license = with lib.licenses; [
+      isc
+      mit # wasm3
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 65ef8f3e8a57..68a7a8ba9cb7 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -241,6 +241,8 @@ lib.makeScope newScope (self: {
 
   virtualjaguar = self.callPackage ./cores/virtualjaguar.nix { };
 
+  wasm4 = self.callPackage ./cores/wasm4.nix { };
+
   x1 = self.callPackage ./cores/x1.nix { };
 
   yabause = self.callPackage ./cores/yabause.nix { };
