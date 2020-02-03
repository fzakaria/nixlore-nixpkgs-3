From: "Gabriel Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change `nix.maxJobs` default to reflect remote builds
Date: Mon, 03 Feb 2020 21:25:32 +0000
Message-ID: <79183.patch.60c5a66c9179@nixpkgs.nixlore.dev>
In-Reply-To: <79183@nixpkgs.nixlore.dev>
References: <79183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79183/commits/60c5a66c917971e661b49868f73d52066f1322d2
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/nix/issues/1216#issuecomment-581609266

This ensures that remote builds don't inadvertently exhaust the available
`nixbld*` users when dealing with over 32 cores
---
 nixos/modules/services/misc/nix-daemon.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 17c3582db0f6..973dd6e57e47 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -443,7 +443,19 @@ in
         fi
       '';
 
-    nix.nrBuildUsers = mkDefault (lib.max 32 (if cfg.maxJobs == "auto" then 0 else cfg.maxJobs));
+    nix.nrBuildUsers =
+      let
+        remoteJobs =
+          if cfg.distributedBuilds
+          then
+            builtins.foldl' builtins.add 0
+              (map (machine: machine.maxJobs) cfg.buildMachines)
+          else 0;
+
+        totalJobs = cfg.maxJobs + remoteJobs;
+
+      in
+        mkDefault (lib.max 32 (if cfg.maxJobs == "auto" then 0 else totalJobs));
 
     users.users = nixbldUsers;
 
