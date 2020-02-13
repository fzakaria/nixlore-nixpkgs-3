From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.docker-preloader: Port to Python
Date: Thu, 13 Feb 2020 19:56:46 +0000
Message-ID: <80051.patch.1e4f0e9db5a6@nixpkgs.nixlore.dev>
In-Reply-To: <80051@nixpkgs.nixlore.dev>
References: <80051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80051/commits/1e4f0e9db5a66a97901e05eb67da7ec3ba713945
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/docker-preloader.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/docker-preloader.nix b/nixos/tests/docker-preloader.nix
index c3e8aced351a..acf7a3e8faa9 100644
--- a/nixos/tests/docker-preloader.nix
+++ b/nixos/tests/docker-preloader.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ...} : {
+import ./make-test-python.nix ({ pkgs, ...} : {
   name = "docker-preloader";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ lewo ];
@@ -18,10 +18,10 @@ import ./make-test.nix ({ pkgs, ...} : {
         };
   };
   testScript = ''
-    startAll;
+    start_all()
 
-    $docker->waitForUnit("sockets.target");
-    $docker->succeed("docker run nix nix-store --version");
-    $docker->succeed("docker run bash bash --version");
+    docker.wait_for_unit("sockets.target")
+    docker.succeed("docker run nix nix-store --version")
+    docker.succeed("docker run bash bash --version")
   '';
 })
