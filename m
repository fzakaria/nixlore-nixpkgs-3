From: "Adam Finn Tulinius" <atu@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: add missing systemd restart options
Date: Thu, 21 Feb 2019 14:21:03 +0000
Message-ID: <56152.patch.291c80988801@nixpkgs.nixlore.dev>
In-Reply-To: <56152@nixpkgs.nixlore.dev>
References: <56152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56152/commits/291c80988801b4c7a59e722762a1993b70f707c7
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/proxy.nix     | 2 ++
 nixos/modules/services/cluster/kubernetes/scheduler.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/modules/services/cluster/kubernetes/proxy.nix b/nixos/modules/services/cluster/kubernetes/proxy.nix
index 6bcf2eaca82a..83cd3e231000 100644
--- a/nixos/modules/services/cluster/kubernetes/proxy.nix
+++ b/nixos/modules/services/cluster/kubernetes/proxy.nix
@@ -64,6 +64,8 @@ in
           ${cfg.extraOpts}
         '';
         WorkingDirectory = top.dataDir;
+        Restart = "on-failure";
+        RestartSec = 5;
       };
     };
 
diff --git a/nixos/modules/services/cluster/kubernetes/scheduler.nix b/nixos/modules/services/cluster/kubernetes/scheduler.nix
index 655e6f8b6e20..0305b9aefe59 100644
--- a/nixos/modules/services/cluster/kubernetes/scheduler.nix
+++ b/nixos/modules/services/cluster/kubernetes/scheduler.nix
@@ -76,6 +76,8 @@ in
         WorkingDirectory = top.dataDir;
         User = "kubernetes";
         Group = "kubernetes";
+        Restart = "on-failure";
+        RestartSec = 5;
       };
     };
 
