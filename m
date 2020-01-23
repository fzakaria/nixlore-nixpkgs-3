From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fixup! nixos/docker-containers.nix: support images from derivation
Date: Thu, 23 Jan 2020 13:41:11 +0000
Message-ID: <78366.patch.64f8beb448a3@nixpkgs.nixlore.dev>
In-Reply-To: <78366@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366/commits/64f8beb448a3b6a8eff20754da005732d07b7a94
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/docker-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/docker-containers.nix b/nixos/tests/docker-containers.nix
index b584be847f42..9be9bfa80ce0 100644
--- a/nixos/tests/docker-containers.nix
+++ b/nixos/tests/docker-containers.nix
@@ -15,7 +15,7 @@ import ./make-test.nix ({ pkgs, lib, ... }:
 
         docker-containers.nginx = {
           image = "nginx-container";
-          imageFile = pkgs.dockerTools.examples.nginx
+          imageFile = pkgs.dockerTools.examples.nginx;
           ports = ["8181:80"];
         };
       };
