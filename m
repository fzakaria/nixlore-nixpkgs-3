From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rdma-core: fix systemd service depencies
Date: Mon, 05 Feb 2018 03:53:08 +0000
Message-ID: <34607.patch.4e52526cb40f@nixpkgs.nixlore.dev>
In-Reply-To: <34607@nixpkgs.nixlore.dev>
References: <34607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34607/commits/4e52526cb40f8c6155d87b7524ed41f60050e79b
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/rxe.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/rxe.nix b/nixos/modules/services/networking/rxe.nix
index 74795ca8c0ed..a6a069ec50c0 100644
--- a/nixos/modules/services/networking/rxe.nix
+++ b/nixos/modules/services/networking/rxe.nix
@@ -47,10 +47,9 @@ in {
       path = with pkgs; [ kmod rdma-core ];
       description = "RoCE interfaces";
 
-      wantedBy = [ "sysinit.target" ];
-      after = [ "systemd-modules-load.service" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "systemd-modules-load.service" "network-online.target" ];
       wants = [ "network-pre.target" ];
-      before = [ "network-pre.target" ];
 
       serviceConfig = {
         Type = "oneshot";
