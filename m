From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] waitUntilSucceeds to avoid potential weird async issues
Date: Mon, 04 Feb 2019 08:41:57 +0000
Message-ID: <55179.patch.4d245c86efc8@nixpkgs.nixlore.dev>
In-Reply-To: <55179@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179/commits/4d245c86efc8814c3c38a7dc0774fc966c8d00a8
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker-containers.nix | 2 +-
 nixos/tests/docker-containers.nix                  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 0fd41fb78ec8..3d0c905911cb 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -203,7 +203,7 @@ in {
   options.docker-containers = mkOption {
     default = {};
     type = types.attrsOf (types.submodule dockerContainer);
-    description = "Docker containers to run.";
+    description = "Docker containers to run as systemd services.";
   };
 
   config = {
diff --git a/nixos/tests/docker-containers.nix b/nixos/tests/docker-containers.nix
index f54de916aac6..972552735202 100644
--- a/nixos/tests/docker-containers.nix
+++ b/nixos/tests/docker-containers.nix
@@ -24,6 +24,6 @@ import ./make-test.nix ({ pkgs, lib, ... }: {
     startAll;
     $docker->waitForUnit("docker-nginx.service");
     $docker->waitForOpenPort(8181);
-    $docker->succeed("curl http://localhost:8181|grep Hello");
+    $docker->waitUntilSucceeds("curl http://localhost:8181|grep Hello");
   '';
 })
