From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages_6_1.qc71_laptop: fix build for Linux 6.1
Date: Sun, 15 Nov 2026 02:21:57 +0000
Message-ID: <588440.patch.ea6486b82f43@nixpkgs.nixlore.dev>
In-Reply-To: <588440@nixpkgs.nixlore.dev>
References: <588440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588440/commits/ea6486b82f4322f83d768ac734b545caa40b45b5
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch sent upstream at https://github.com/pobrn/qc71_laptop/pull/27

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/os-specific/linux/qc71_laptop/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/qc71_laptop/default.nix b/pkgs/os-specific/linux/qc71_laptop/default.nix
index 4c3245bc829d..fa3e79de3311 100644
--- a/pkgs/os-specific/linux/qc71_laptop/default.nix
+++ b/pkgs/os-specific/linux/qc71_laptop/default.nix
@@ -21,6 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-sRvxcdocYKnwMH/qYkKj66uClI1bSmMSxXHrHsc7uco=";
   };
 
+  # https://github.com/pobrn/qc71_laptop/pull/27
+  postPatch = lib.optionalString (kernel.kernelOlder "6.2") ''
+    substituteInPlace battery.c \
+      --replace-fail 'KERNEL_VERSION(6, 2, 0)' 'KERNEL_VERSION(6, 1, 191)'
+  '';
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   makeFlags = kernelModuleMakeFlags ++ [
@@ -51,6 +57,5 @@ stdenv.mkDerivation (finalAttrs: {
       lucasfa
     ];
     platforms = [ "x86_64-linux" ];
-    broken = kernel.kernelOlder "6.6";
   };
 })
