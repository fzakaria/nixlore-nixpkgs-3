From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] libretro.mesen2: init at 0-unstable-2026-12-20
Date: Thu, 31 Dec 2026 19:51:27 +0000
Message-ID: <609932.patch.75440b4e2515@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/75440b4e251537e721e91ae5b62a422baf17b197
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/mesen2.nix      | 26 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/mesen2.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/mesen2.nix b/pkgs/by-name/li/libretroPackages/cores/mesen2.nix
new file mode 100644
index 000000000000..1074aae55c6d
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/mesen2.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mesen2";
+  version = "0-unstable-2026-12-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "MesenCE";
+    rev = "355db60085898d413a5283b754295bc4419b4b69";
+    hash = "sha256-NSRznKRskR2wzA35a7i8GOiFoOG6ABLjdDPTgktfVkU=";
+  };
+
+  # platform=osx needs xcodebuild and targets x86_64 by default
+  makeFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "platform=" ];
+
+  meta = {
+    description = "Port of MesenCE to libretro";
+    homepage = "https://github.com/libretro/MesenCE";
+    license = lib.licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 549f20dde485..56c72e514c9e 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -148,6 +148,8 @@ lib.makeScope newScope (self: {
 
   mesen-s = self.callPackage ./cores/mesen-s.nix { };
 
+  mesen2 = self.callPackage ./cores/mesen2.nix { };
+
   meteor = self.callPackage ./cores/meteor.nix { };
 
   mgba = self.callPackage ./cores/mgba.nix { };
