From: =?utf-8?q?Guillaume_Mass=C3=A9?= <masgui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: set current-context and context name correctly
Date: Tue, 05 Mar 2019 03:53:23 +0000
Message-ID: <56864.patch.d05be834d0ff@nixpkgs.nixlore.dev>
In-Reply-To: <56864@nixpkgs.nixlore.dev>
References: <56864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56864/commits/d05be834d0ff6606d3335967690866f23ffd130c
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixed two bugs in mkKubeConfig helper function:

current-context was incorrectly set inside a context where
it should be at the top level.

context should have a name
---
 nixos/modules/services/cluster/kubernetes/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 375e33e91b5a..db1bb3afb872 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -10,8 +10,10 @@ let
     kind = "Config";
     clusters = [{
       name = "local";
-      cluster.certificate-authority = cfg.caFile;
-      cluster.server = conf.server;
+      cluster = {
+        certificate-authority = cfg.caFile;
+        server = conf.server;
+      }
     }];
     users = [{
       inherit name;
@@ -25,8 +27,9 @@ let
         cluster = "local";
         user = name;
       };
-      current-context = "local";
+      name = name;
     }];
+    current-context = "local";
   });
 
   caCert = secret "ca";
