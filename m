From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_3_10: 3.10.96 -> 3.10.97
Date: Thu, 25 Feb 2016 21:46:38 +0000
Message-ID: <13405.c189000731@nixpkgs.nixlore.dev>
In-Reply-To: <13405@nixpkgs.nixlore.dev>
References: <13405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13405#issuecomment-189000731
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly something like this, although bit hacky: (I have this in our internal nixpkgs fork at work)

```
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index fc54715..701f9a8 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -362,7 +362,7 @@ with stdenv.lib;
   X86_MCE y

   # PCI-Expresscard hotplug support
-  HOTPLUG_PCI_PCIE y
+  ${optionalString (versionAtLeast version "3.12") "HOTPLUG_PCI_PCIE y"}

   # Linux containers.
   NAMESPACES? y #  Required by 'unshare' used by 'nixos-install'
```
