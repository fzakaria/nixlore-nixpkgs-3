From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubo: start ipfs.service with multi-user.target
Date: Tue, 22 Dec 2026 19:36:25 +0000
Message-ID: <606088.patch.4312c424b822@nixpkgs.nixlore.dev>
In-Reply-To: <606088@nixpkgs.nixlore.dev>
References: <606088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606088/commits/4312c424b8224c1341f02f15577557b4dafb13f2
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/kubo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
index 9c08028a0842..78bfbd029735 100644
--- a/nixos/modules/services/network-filesystems/kubo.nix
+++ b/nixos/modules/services/network-filesystems/kubo.nix
@@ -436,7 +436,7 @@ in
       // lib.optionalAttrs (cfg.serviceFdlimit != null) { LimitNOFILE = cfg.serviceFdlimit; };
     }
     // lib.optionalAttrs (!cfg.startWhenNeeded) {
-      wantedBy = [ "default.target" ];
+      wantedBy = [ "multi-user.target" ];
     };
 
     systemd.sockets.ipfs-gateway = {
