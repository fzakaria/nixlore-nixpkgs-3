From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fixup! nixos/docker-containers.nix: support images from derivation
Date: Thu, 23 Jan 2020 13:41:08 +0000
Message-ID: <78366.patch.e29c35e2f088@nixpkgs.nixlore.dev>
In-Reply-To: <78366@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366/commits/e29c35e2f08811b9b40a51506b56e0d9631970cf
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker-containers.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 55ef40fe8b51..fa0a25d80c76 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -222,9 +222,8 @@ let
 
       ExecStartPre = ["-${pkgs.docker}/bin/docker rm -f ${name}"
                       "-${pkgs.docker}/bin/docker image prune -f"] ++
-        (if (container.imageFile != null)
-                then ["${pkgs.docker}/bin/docker load -i ${container.imageFile}"]
-                else ["${pkgs.docker}/bin/docker pull ${container.image}"]);
+        (optional (container.imageFile != null)
+                ["${pkgs.docker}/bin/docker load -i ${container.imageFile}"]);
 
       ExecStop = ''${pkgs.bash}/bin/sh -c "[ $SERVICE_RESULT = success ] || ${pkgs.docker}/bin/docker stop ${name}"'';
       ExecStopPost = "-${pkgs.docker}/bin/docker rm -f ${name}";
