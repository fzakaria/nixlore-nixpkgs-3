From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos: hint about security.setuidOwners/Programs -> security.wrappers
Date: Tue, 14 Feb 2017 22:06:50 +0000
Message-ID: <22806.patch.b1bfe9d3db71@nixpkgs.nixlore.dev>
In-Reply-To: <22806@nixpkgs.nixlore.dev>
References: <22806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22806/commits/b1bfe9d3db71de1aa9524ec76b188cfe4cd7dd3e
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let users know about the option rename / change during nixos-rebuild
with a useful message instead of an error (with no way forward).
---
 nixos/modules/rename.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index e419474b3e32..ee68f8bff81a 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -32,6 +32,9 @@ with lib;
 
     (mkRenamedOptionModule [ "services" "clamav" "updater" "config" ] [ "services" "clamav" "updater" "extraConfig" ])
 
+    (mkRemovedOptionModule [ "security" "setuidOwners" ] "Use security.wrappers instead")
+    (mkRemovedOptionModule [ "security" "setuidPrograms" ] "Use security.wrappers instead")
+
     # Old Grub-related options.
     (mkRenamedOptionModule [ "boot" "initrd" "extraKernelModules" ] [ "boot" "initrd" "kernelModules" ])
     (mkRenamedOptionModule [ "boot" "extraKernelParams" ] [ "boot" "kernelParams" ])
