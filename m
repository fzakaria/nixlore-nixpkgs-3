From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] linux/common-config: allow drm_log
Date: Wed, 16 Dec 2026 13:14:12 +0000
Message-ID: <603195.patch.850897c8877a@nixpkgs.nixlore.dev>
In-Reply-To: <603195@nixpkgs.nixlore.dev>
References: <603195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603195/commits/850897c8877aaf9fc880243f0d5aacf307cd9a18
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216131412.30GPRxNRiW9P58HTllUo7EQQ67WODxZvqkbvnE1Mp4Q@z>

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
