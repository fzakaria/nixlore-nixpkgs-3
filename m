From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/k3s: remove unneeded sudo in test
Date: Thu, 09 Apr 2020 07:55:34 +0000
Message-ID: <84783.patch.589644afefec@nixpkgs.nixlore.dev>
In-Reply-To: <84783@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783/commits/589644afefec6148fafea0d3a3d1af4b1d296af6
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/k3s.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/k3s.nix b/nixos/tests/k3s.nix
index 9f9c79fb699c..5bda6f493f0e 100644
--- a/nixos/tests/k3s.nix
+++ b/nixos/tests/k3s.nix
@@ -64,17 +64,15 @@ in
     start_all()
 
     k3s.wait_for_unit("k3s")
-    k3s.succeed("sudo k3s kubectl cluster-info")
+    k3s.succeed("k3s kubectl cluster-info")
     k3s.fail("sudo -u noprivs k3s kubectl cluster-info")
     # k3s.succeed("k3s check-config") # fails with the current nixos kernel config, uncomment once this passes
 
     k3s.succeed(
-        "zcat ${pauseImage} | sudo k3s ctr image import -"
+        "zcat ${pauseImage} | k3s ctr image import -"
     )
 
-    k3s.succeed(
-        "sudo k3s kubectl apply -f ${testPodYaml}"
-    )
-    k3s.succeed("sudo k3s kubectl wait --for 'condition=Ready' pod/test")
+    k3s.succeed("k3s kubectl apply -f ${testPodYaml}")
+    k3s.succeed("k3s kubectl wait --for 'condition=Ready' pod/test")
   '';
 })
