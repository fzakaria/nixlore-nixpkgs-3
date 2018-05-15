From: "Yorick" <yorickvanpelt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux: config: remove prefix on KEY_DH_OPERATIONS
Date: Tue, 15 May 2018 12:02:42 +0000
Message-ID: <40546.patch.c7e8ddc066ea@nixpkgs.nixlore.dev>
In-Reply-To: <40546@nixpkgs.nixlore.dev>
References: <40546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40546/commits/c7e8ddc066ea4d06b979c066fa983f3d1c00d232
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index ebb569689b29..ec2b2f387950 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -639,7 +639,7 @@ with stdenv.lib;
   
   # needed for iwd WPS support (wpa_supplicant replacement)
   ${optionalString (versionAtLeast version "4.7") ''
-    CONFIG_KEY_DH_OPERATIONS y
+    KEY_DH_OPERATIONS y
   ''}
 
   # Disable the firmware helper fallback, udev doesn't implement it any more
