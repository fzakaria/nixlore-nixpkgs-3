From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.b2: init at 0-unstable-2026-12-12
Date: Fri, 01 Jan 2027 13:12:17 +0000
Message-ID: <610142.patch.c7e6bd551111@nixpkgs.nixlore.dev>
In-Reply-To: <610142@nixpkgs.nixlore.dev>
References: <610142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610142/commits/c7e6bd55111143de384853d08fdbac1bc389af6f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/b2.nix | 38 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/b2.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/b2.nix b/pkgs/by-name/li/libretroPackages/cores/b2.nix
new file mode 100644
index 000000000000..6579e93a81a5
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/b2.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libuuid,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "b2";
+  version = "0-unstable-2026-12-12";
+
+  src = fetchFromGitHub {
+    owner = "zoltanvb";
+    repo = "b2-libretro";
+    rev = "13a9eb9d3c1edf84c0af79f009050a3a9a3a0a09";
+    hash = "sha256-Cz8ZbVIaXygA0P6ArYBfK3GoR6wXMpURCDaXs9CMTt4=";
+  };
+
+  # Use the deployment target of nixpkgs
+  postPatch = ''
+    substituteInPlace src/libretro/Makefile \
+      --replace-fail '-mmacosx-version-min=10.12' ""
+  '';
+
+  extraBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libuuid ];
+
+  makefile = "Makefile";
+  preBuild = "cd src/libretro";
+
+  meta = {
+    description = "Port of b2 to libretro (BBC Micro)";
+    homepage = "https://github.com/zoltanvb/b2-libretro";
+    license = with lib.licenses; [
+      gpl3Only
+      unfreeRedistributable # built-in system ROMs
+    ];
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index be167d5ba850..99868cb0ccb0 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -12,6 +12,8 @@ lib.makeScope newScope (self: {
 
   azahar = self.callPackage ./cores/azahar.nix { };
 
+  b2 = self.callPackage ./cores/b2.nix { };
+
   beetle-gba = self.callPackage ./cores/beetle-gba.nix { };
 
   beetle-lynx = self.callPackage ./cores/beetle-lynx.nix { };
