From: "Al Zohali" <zohl@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ChromiumOS kernel option fixup
Date: Mon, 07 Mar 2016 19:36:23 +0000
Message-ID: <13745.patch.9d03355bedb3@nixpkgs.nixlore.dev>
In-Reply-To: <13745@nixpkgs.nixlore.dev>
References: <13745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13745/commits/9d03355bedb392910f8cd3fcae5891f728c7051e
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 254910cf842a..f3dd32386bc9 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -478,7 +478,9 @@ with stdenv.lib;
   ''}
   ${optionalString (versionAtLeast version "3.7") ''
     MEDIA_USB_SUPPORT y
-    MEDIA_PCI_SUPPORT y
+    ${optionalString (!(features.chromiumos or false)) ''
+      MEDIA_PCI_SUPPORT y
+    ''}
   ''}
 
   # Our initrd init uses shebang scripts, so can't be modular.
