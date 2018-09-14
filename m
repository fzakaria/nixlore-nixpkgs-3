From: "haslersn" <haslersn@fius.informatik.uni-stuttgart.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! mkspiffs: init at 0.2.3
Date: Fri, 14 Sep 2018 21:11:46 +0000
Message-ID: <46674.patch.0ba5ec5cebb7@nixpkgs.nixlore.dev>
In-Reply-To: <46674@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674/commits/0ba5ec5cebb7a834b1bff755ec7a973fd4ac404b
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapted the comments to the previous fixup
---
 pkgs/tools/filesystems/mkspiffs/default.nix | 4 ++--
 pkgs/tools/filesystems/mkspiffs/presets.nix | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
index 088dfbff6f3b..02b160f2cebf 100644
--- a/pkgs/tools/filesystems/mkspiffs/default.nix
+++ b/pkgs/tools/filesystems/mkspiffs/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, git }:
 
-# We can build mkspiffs with custom CPPFLAGS by passing them in extraBuidFlags.
-# The upstream has several named presets for CPPFLAGS whose names will be passed in buildConfigName.
+# Changing the variables CPPFLAGS and BUILD_CONFIG_NAME can be done by
+# overriding the same-named attributes. See ./presets.nix for examples.
 
 stdenv.mkDerivation rec {
   name = "mkspiffs-${version}";
diff --git a/pkgs/tools/filesystems/mkspiffs/presets.nix b/pkgs/tools/filesystems/mkspiffs/presets.nix
index 33141c472dd0..c0b74d9cf1b7 100644
--- a/pkgs/tools/filesystems/mkspiffs/presets.nix
+++ b/pkgs/tools/filesystems/mkspiffs/presets.nix
@@ -1,5 +1,7 @@
 { lib, mkspiffs }:
 
+# We provide the same presets as the upstream
+
 lib.mapAttrs (
   name: { CPPFLAGS }:
   mkspiffs.overrideAttrs (drv: {
