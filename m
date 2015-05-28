From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] Make proxy test more robust
Date: Thu, 28 May 2015 18:01:31 +0000
Message-ID: <8043.patch.dc87ca0377a6@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/dc87ca0377a69f1f18ad97f1ee6687501f4bcbbd
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/build/25322489
(cherry picked from commit c839c988f4f7546552217b76e8285d085b87b91e)
---
 nixos/tests/proxy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/proxy.nix b/nixos/tests/proxy.nix
index b43ce1b8e680..3fee1d325384 100644
--- a/nixos/tests/proxy.nix
+++ b/nixos/tests/proxy.nix
@@ -67,6 +67,7 @@ in
       $proxy->waitForUnit("httpd");
       $backend1->waitForUnit("httpd");
       $backend2->waitForUnit("httpd");
+      $client->waitForUnit("network.target");
 
       # With the back-ends up, the proxy should work.
       $client->succeed("curl --fail http://proxy/");
