From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/48] linux/common-config: allow drm_log
Date: Sat, 19 Dec 2026 12:59:36 +0000
Message-ID: <604641.patch.cc7c0558037b@nixpkgs.nixlore.dev>
In-Reply-To: <604641@nixpkgs.nixlore.dev>
References: <604641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604641/commits/cc7c0558037bfe7d116adcc04a75bc4a09be2417
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219125936.blqg96rgRLG9ZyxsRzUIQumzgef9fiptV9O0JM8DfqI@z>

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
