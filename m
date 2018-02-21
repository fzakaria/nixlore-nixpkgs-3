From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/ceph: Prepend /bin/kill with ${pkgs.coreutil} so that it gets the proper path
Date: Wed, 21 Feb 2018 22:13:29 +0000
Message-ID: <35299.patch.e71d50019cef@nixpkgs.nixlore.dev>
In-Reply-To: <35299@nixpkgs.nixlore.dev>
References: <35299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35299/commits/e71d50019cef26da49b47e244d49e4221c34a4c0
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ceph.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
index 0e75c7cd3b72..0f58851c24d5 100644
--- a/nixos/modules/services/network-filesystems/ceph.nix
+++ b/nixos/modules/services/network-filesystems/ceph.nix
@@ -26,7 +26,7 @@ let
       LimitNOFILE = 1048576;
       LimitNPROC = 1048576;
       Environment = "CLUSTER=${clusterName}";
-      ExecReload = "/bin/kill -HUP $MAINPID";
+      ExecReload = "${pkgs.coreutil}/bin/kill -HUP $MAINPID";
       PrivateDevices = "yes";
       PrivateTmp = "true";
       ProtectHome = "true";
