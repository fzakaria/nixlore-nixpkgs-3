From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-daemon: Sanity check maxJobs vs nrBuildUsers
Date: Sun, 15 Feb 2015 14:37:43 +0000
Message-ID: <6357.patch.d41367735d21@nixpkgs.nixlore.dev>
In-Reply-To: <6357@nixpkgs.nixlore.dev>
References: <6357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6357/commits/d41367735d21c61f9260ef6037d8f4c6096baa80
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index e2548864af5b..9979c6c9815b 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -323,7 +323,12 @@ in
         fi
       '';
 
-    users.extraUsers = map makeNixBuildUser (range 1 cfg.nrBuildUsers);
+    users.extraUsers =
+      if cfg.nrBuildUsers >= cfg.maxJobs then
+        map makeNixBuildUser (range 1 cfg.nrBuildUsers)
+      else
+        throw "Not enough build users (${cfg.nrBuildUsers}) to support ${cfg.maxJobs} build jobs. Change nrBuildUsers or maxJobs."
+      ;
 
     system.activationScripts.nix = stringAfter [ "etc" "users" ]
       ''
