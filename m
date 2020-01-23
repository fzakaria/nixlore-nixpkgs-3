From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fixup! nixos/docker-containers.nix: support images from derivation
Date: Thu, 23 Jan 2020 13:41:07 +0000
Message-ID: <78366.patch.256d7050def8@nixpkgs.nixlore.dev>
In-Reply-To: <78366@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366/commits/256d7050def8e482b5e3fa6074c590ff115476c8
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker-containers.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 5d34fb0db0df..55ef40fe8b51 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -21,6 +21,9 @@ let
           description = ''
             Path to an image file to load instead of pulling from a registry.
             If defined, do not pull from registry.
+
+            You still need to set the <literal>image</literal> attribute, as it
+            will be used as the image name for docker to start a container.
           '';
           example = literalExample "pkgs.dockerTools.buildDockerImage {...};";
         };
