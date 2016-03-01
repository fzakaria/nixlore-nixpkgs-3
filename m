From: "Marko Poikonen" <marko@poikonen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enabling Media PCI adapters (needed for PCI DVB cards)
Date: Tue, 01 Mar 2016 20:03:15 +0000
Message-ID: <13600.patch.ede005ad3fc1@nixpkgs.nixlore.dev>
In-Reply-To: <13600@nixpkgs.nixlore.dev>
References: <13600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13600/commits/ede005ad3fc121042139c7f3a10aca8fb993509c
X-GitHub-Login: MtP76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 4de27fd3000d..254910cf842a 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -478,6 +478,7 @@ with stdenv.lib;
   ''}
   ${optionalString (versionAtLeast version "3.7") ''
     MEDIA_USB_SUPPORT y
+    MEDIA_PCI_SUPPORT y
   ''}
 
   # Our initrd init uses shebang scripts, so can't be modular.
