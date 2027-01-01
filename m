From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.ardens: init at 0.25.16
Date: Fri, 01 Jan 2027 13:57:01 +0000
Message-ID: <610159.patch.0edec3c31973@nixpkgs.nixlore.dev>
In-Reply-To: <610159@nixpkgs.nixlore.dev>
References: <610159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610159/commits/0edec3c31973d42f78feee3c33fb540d423c0990
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/ardens.nix      | 40 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/ardens.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/ardens.nix b/pkgs/by-name/li/libretroPackages/cores/ardens.nix
new file mode 100644
index 000000000000..88f562bfb904
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/ardens.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  mkLibretroCore,
+  nix-update-script,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "ardens";
+  version = "0.25.16";
+
+  src = fetchFromGitHub {
+    owner = "tiberiusbrown";
+    repo = "Ardens";
+    tag = "v${finalAttrs.version}";
+    postCheckout = ''
+      git -C "$out" submodule update --init --depth 1 deps/miniz
+    '';
+    hash = "sha256-enVl/Bri/EiEBVTzHvkZBCW8aOHp1swYZCgxwEhwdaE=";
+  };
+
+  # Otherwise read with git
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "git_describe(ARDENS_VERSION)" "set(ARDENS_VERSION v${finalAttrs.version})"
+  '';
+
+  extraNativeBuildInputs = [ cmake ];
+  makefile = "Makefile";
+  cmakeFlags = [ (lib.cmakeBool "ARDENS_LIBRETRO" true) ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Arduboy emulator core for libretro";
+    homepage = "https://github.com/tiberiusbrown/Ardens";
+    changelog = "https://github.com/tiberiusbrown/Ardens/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 9df5f6550780..95d35a6088c5 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -10,6 +10,8 @@ lib.makeScope newScope (self: {
 
   applewin = self.callPackage ./cores/applewin.nix { };
 
+  ardens = self.callPackage ./cores/ardens.nix { };
+
   armsx2 = self.callPackage ./cores/armsx2.nix { };
 
   atari800 = self.callPackage ./cores/atari800.nix { };
