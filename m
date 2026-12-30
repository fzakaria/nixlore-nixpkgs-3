From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.oberon: init at 0-unstable-2026-08-23
Date: Wed, 30 Dec 2026 18:26:41 +0000
Message-ID: <609524.patch.a147b4e677ef@nixpkgs.nixlore.dev>
In-Reply-To: <609524@nixpkgs.nixlore.dev>
References: <609524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609524/commits/a147b4e677ef6ba576e2e2ac0539d65ecfea9e6c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/oberon.nix      | 22 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/oberon.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/oberon.nix b/pkgs/by-name/li/libretroPackages/cores/oberon.nix
new file mode 100644
index 000000000000..bed7b57d9e43
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/oberon.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "oberon";
+  version = "0-unstable-2026-08-23";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "oberon-risc-emu";
+    rev = "5be71d885b87b7cd7c635bf330764fcc4f3905fe";
+    hash = "sha256-CBV1q8hlO/3QKHiNw8LnjcmjyKcIuFRAweY6+kvnfQ0=";
+  };
+
+  meta = {
+    description = "Port of oberon-risc-emu to libretro";
+    homepage = "https://github.com/libretro/oberon-risc-emu";
+    license = lib.licenses.isc;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 519697a56edc..401b7ec15dde 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -164,6 +164,8 @@ lib.makeScope newScope (self: {
 
   o2em = self.callPackage ./cores/o2em.nix { };
 
+  oberon = self.callPackage ./cores/oberon.nix { };
+
   openlara = self.callPackage ./cores/openlara.nix { };
 
   opera = self.callPackage ./cores/opera.nix { };
