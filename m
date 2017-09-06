From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] glusterfs service: Change default killMode to "control-group".
Date: Wed, 06 Sep 2017 23:23:43 +0000
Message-ID: <29062.patch.18eecae4b620@nixpkgs.nixlore.dev>
In-Reply-To: <29062@nixpkgs.nixlore.dev>
References: <29062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29062/commits/18eecae4b620dc345c10b0af804591d635b4b358
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a better default for NixOS because it ensures that config
changes happen fully when NixOS users expect it.
---
 nixos/modules/services/network-filesystems/glusterfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
index e7f2de0a2dc7..15777d45f785 100644
--- a/nixos/modules/services/network-filesystems/glusterfs.nix
+++ b/nixos/modules/services/network-filesystems/glusterfs.nix
@@ -74,7 +74,7 @@ in
           (for example, when you want to restart them manually at a later time),
           set this to 'process'.
         '';
-        default = "process";
+        default = "control-group";
       };
 
       stopKillTimeout = mkOption {
