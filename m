From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] nova: use qemu instead of kvm
Date: Thu, 13 Oct 2016 20:29:35 +0000
Message-ID: <19529.patch.fd148339143d@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/fd148339143d8d20c25bd05f5c011560f952b141
X-GitHub-Login: nlewo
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
