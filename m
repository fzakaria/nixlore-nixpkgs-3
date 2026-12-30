From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.lutro: init at 0-unstable-2026-12-09
Date: Wed, 30 Dec 2026 15:33:36 +0000
Message-ID: <609476.patch.aea5931ca475@nixpkgs.nixlore.dev>
In-Reply-To: <609476@nixpkgs.nixlore.dev>
References: <609476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609476/commits/aea5931ca4752bd09ebb8fe748f51d577847f730
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/lutro.nix       | 25 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/lutro.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/lutro.nix b/pkgs/by-name/li/libretroPackages/cores/lutro.nix
new file mode 100644
index 000000000000..caf3eebc46a4
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/lutro.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore (finalAttrs: {
+  core = "lutro";
+  version = "0-unstable-2026-12-09";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-lutro";
+    rev = "7784e02033bf9d786ba55ea1fd33cb0c06fc66b4";
+    hash = "sha256-1rb1Xw/fckPBzlYvDfP2MOO6jL78f7/V3e/eJ4FosOA=";
+  };
+
+  makefile = "Makefile";
+  makeFlags = [ "GIT_VERSION=-${builtins.substring 0 7 finalAttrs.src.rev}" ];
+
+  meta = {
+    description = "Lua game framework for libretro following the LÖVE API";
+    homepage = "https://github.com/libretro/libretro-lutro";
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 4cd486923aef..f2573c9a957b 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -120,6 +120,8 @@ lib.makeScope newScope (self: {
 
   jollycv = self.callPackage ./cores/jollycv.nix { };
 
+  lutro = self.callPackage ./cores/lutro.nix { };
+
   mame = self.callPackage ./cores/mame.nix { };
 
   mame2000 = self.callPackage ./cores/mame2000.nix { };
