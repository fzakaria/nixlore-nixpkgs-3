From: "cmacrae" <calum0macrae@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] kbfs service: Require and enable 'keybase' service
Date: Mon, 08 May 2017 08:01:26 +0000
Message-ID: <25610.patch.aa16f9e0e845@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610/commits/aa16f9e0e845ac88bbe3a61e9e0297ef4e535cc7
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/kbfs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
index f776db3a8de6..6b8af9674640 100644
--- a/nixos/modules/services/network-filesystems/kbfs.nix
+++ b/nixos/modules/services/network-filesystems/kbfs.nix
@@ -61,6 +61,7 @@ in {
 
     systemd.user.services.kbfs = {
       description = "Keybase File System";
+      requires = [ "keybase.service" ];
       path = [ "/run/wrappers" ];
       preStart = ''
       ${optionalString cfg.createMountPoint
@@ -74,5 +75,6 @@ in {
     };
 
     environment.systemPackages = [ cfg.package ];
+    services.keybase.enable = true;
   };
 }
