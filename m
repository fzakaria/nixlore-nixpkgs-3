From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update common-config.nix
Date: Sun, 28 Aug 2016 13:15:37 +0000
Message-ID: <18058.patch.5c62b03ac2d6@nixpkgs.nixlore.dev>
In-Reply-To: <18058@nixpkgs.nixlore.dev>
References: <18058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18058/commits/5c62b03ac2d605a01d14f330d99aca9c481560ad
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 313ae59190a2..479eb20865dc 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -168,13 +168,13 @@ with stdenv.lib;
   FRAMEBUFFER_CONSOLE? y
   FRAMEBUFFER_CONSOLE_ROTATION? y
   ${optionalString (stdenv.system == "i686-linux") ''
-    FB_GEODE y
+    FB_GEODE? y
   ''}
 
   # Video configuration.
   # Enable KMS for devices whose X.org driver supports it.
   ${optionalString (versionOlder version "4.3" && !(features.chromiumos or false)) ''
-    DRM_I915_KMS y
+    DRM_I915_KMS? y
   ''}
   # Allow specifying custom EDID on the kernel command line
   DRM_LOAD_EDID_FIRMWARE? y
