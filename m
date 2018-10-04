From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:17:01 +0000
Message-ID: <47856.patch.7f31b717e70b@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/7f31b717e70b8e4497910a2a6fc607275ada58c4
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 3e38662f5b0f..b4b71cd232ed 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -150,7 +150,7 @@ in {
 
       preStart = ''
         mkdir -p /var/log/libvirt/qemu -m 755
-        rm -f /var/run/libvirtd.pid
+        rm -f /run/libvirtd.pid
 
         mkdir -p /var/lib/libvirt
         mkdir -p /var/lib/libvirt/dnsmasq
