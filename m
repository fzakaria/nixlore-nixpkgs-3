From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] nova: use qemu instead of kvm
Date: Thu, 05 Nov 2015 18:47:04 +0000
Message-ID: <10839.patch.e075a957436e@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839/commits/e075a957436ea7976952b0e9a8a60365ce82d5cc
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nova.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nova.nix b/nixos/modules/virtualisation/nova.nix
index 7b12d064a52b..84e52eff7b5f 100644
--- a/nixos/modules/virtualisation/nova.nix
+++ b/nixos/modules/virtualisation/nova.nix
@@ -89,7 +89,7 @@ let
     lock_path = /var/lock/nova
 
     [libvirt]
-    virt_type = qemu
+    virt_type = kvm
 
     [oslo_messaging_rabbit]
     rabbit_host = localhost
