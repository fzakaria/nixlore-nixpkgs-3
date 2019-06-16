From: "duck" <me@duck.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] docker-containers: improve option descriptions and examples
Date: Sun, 16 Jun 2019 20:32:48 +0000
Message-ID: <63241.patch.463120f4ca14@nixpkgs.nixlore.dev>
In-Reply-To: <63241@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241/commits/463120f4ca14180f35f3d73f7a789f8cd68aaff8
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker-containers.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 3c84c98a7ec0..0bd3146e5b9a 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -65,7 +65,12 @@ let
 
         hostname = mkOption {
           type = with types; nullOr str;
-          description = "Set the hostname inside the container. Not required if using Host networking.";
+          description = ''
+            Set the hostname inside the container.
+            If this is not set, the container will assume a hostname corresponding
+            to its engine ID, or the host's hostname if using host networking
+            (see the "network" option)
+          '';
           default = null;
           example = "MyFancyDockerContainer";
         };
@@ -219,7 +224,7 @@ let
           default = [];
           description = "Extra options for <command>docker run</command>.";
           example = literalExample ''
-            ["--network=host"]
+            ["--cpus 1"]
           '';
         };
       };
