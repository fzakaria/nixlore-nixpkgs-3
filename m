From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/77] linux/common-config: allow drm_log
Date: Mon, 07 Dec 2026 12:52:13 +0000
Message-ID: <598753.patch.dc37eeb2e29c@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/dc37eeb2e29cc91a2a950f786f1c1d42df1f75e2
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added in 6.14 https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=f7b42442c4ac142ab5e261858cec48eb6c9c1567
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 133d4a7c4b50..810e5e1c96f5 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -507,6 +507,9 @@ let
         AGP = lib.mkIf (with stdenv.hostPlatform; isPower || isx86) yes;
         DRM = yes;
 
+        # Allow usage of DRM_Log
+        DRM_CLIENT_LOG = whenAtLeast "6.14" yes;
+
         DRM_LEGACY = whenOlder "6.8" no;
 
         # Must be the same as CONFIG_DRM
