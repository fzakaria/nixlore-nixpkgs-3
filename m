From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] nixos/kubernetes: Add longer timeouts for waiting services
Date: Sun, 03 Mar 2019 19:13:29 +0000
Message-ID: <56789.patch.cf8389c9048b@nixpkgs.nixlore.dev>
In-Reply-To: <56789@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789/commits/cf8389c9048b9e46dadc47142f85a6086098e064
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/apiserver.nix | 3 +++
 nixos/modules/services/cluster/kubernetes/pki.nix       | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
index 567d31f06ef7..2e7e2a6ec3e8 100644
--- a/nixos/modules/services/cluster/kubernetes/apiserver.nix
+++ b/nixos/modules/services/cluster/kubernetes/apiserver.nix
@@ -480,6 +480,9 @@ in
           })}
         '';
         script = "echo apiserver control plane is online";
+        serviceConfig = {
+          TimeoutSec = "500";
+        };
       };
     }
   ];
diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index d08d7892bb53..6f3f41072074 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -246,7 +246,7 @@ in
       '')
       ];
       serviceConfig = {
-        TimeoutSec = "300";
+        TimeoutSec = "500";
         RestartSec = "1s";
         Restart = "on-failure";
       };
