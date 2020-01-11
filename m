From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.docker-containers: port to python
Date: Sat, 11 Jan 2020 00:00:20 +0000
Message-ID: <77479.patch.86d286081a9a@nixpkgs.nixlore.dev>
In-Reply-To: <77479@nixpkgs.nixlore.dev>
References: <77479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77479/commits/86d286081a9ab27eb599a488e5bff01cfed918c3
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/docker-containers.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/docker-containers.nix b/nixos/tests/docker-containers.nix
index 9be9bfa80ce0..054499658fdd 100644
--- a/nixos/tests/docker-containers.nix
+++ b/nixos/tests/docker-containers.nix
@@ -1,8 +1,6 @@
 # Test Docker containers as systemd units
 
-import ./make-test.nix ({ pkgs, lib, ... }:
-
-{
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
   name = "docker-containers";
   meta = {
     maintainers = with lib.maintainers; [ benley mkaito ];
@@ -11,8 +9,6 @@ import ./make-test.nix ({ pkgs, lib, ... }:
   nodes = {
     docker = { pkgs, ... }:
       {
-        virtualisation.docker.enable = true;
-
         docker-containers.nginx = {
           image = "nginx-container";
           imageFile = pkgs.dockerTools.examples.nginx;
@@ -22,9 +18,8 @@ import ./make-test.nix ({ pkgs, lib, ... }:
   };
 
   testScript = ''
-    startAll;
-    $docker->waitForUnit("docker-nginx.service");
-    $docker->waitForOpenPort(8181);
-    $docker->waitUntilSucceeds("curl http://localhost:8181|grep Hello");
+    docker.wait_for_unit("docker-nginx.service")
+    docker.wait_for_open_port(8181)
+    docker.wait_until_succeeds("curl http://localhost:8181|grep Hello")
   '';
 })
