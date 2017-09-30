From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] glusterfs service: Don't make it a prerequisite of network-online.target.
Date: Sat, 30 Sep 2017 13:26:35 +0000
Message-ID: <29952.patch.e8b54c78222f@nixpkgs.nixlore.dev>
In-Reply-To: <29952@nixpkgs.nixlore.dev>
References: <29952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29952/commits/e8b54c78222fc99d3de830806a522914be10c468
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces dependency cycles.

A network file system to be running is not required for a network
connection to be available.

https://github.com/NixOS/nixpkgs/commit/19759cfeab0b749666dafdf52a0aad79123a2126#commitcomment-22044519
(cherry picked from commit 5e2815dfb733ea042cd64188cd91158356ca1a11)
---
 nixos/modules/services/network-filesystems/glusterfs.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
index e7f52bc4a7d1..518ae74ee5ab 100644
--- a/nixos/modules/services/network-filesystems/glusterfs.nix
+++ b/nixos/modules/services/network-filesystems/glusterfs.nix
@@ -106,7 +106,6 @@ in
 
       requires = [ "rpcbind.service" ];
       after = [ "rpcbind.service" "network.target" "local-fs.target" ];
-      before = [ "network-online.target" ];
 
       preStart = ''
         install -m 0755 -d /var/log/glusterfs
