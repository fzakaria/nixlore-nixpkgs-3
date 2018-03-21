From: "Thomas Karolski" <JimmyPaterson@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix permission on working directory
Date: Wed, 21 Mar 2018 01:26:15 +0000
Message-ID: <37515.patch.e5073bcb8099@nixpkgs.nixlore.dev>
In-Reply-To: <37515@nixpkgs.nixlore.dev>
References: <37515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37515/commits/e5073bcb8099a331251f1a7928dfc752459967ea
X-GitHub-Login: MHOOO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The working directory needs the x flag, otherwise executors (e.g. sparks executor) are unable to cd into their sandbox and create e.g. temporary files.
---
 nixos/modules/services/misc/mesos-slave.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/mesos-slave.nix b/nixos/modules/services/misc/mesos-slave.nix
index 12485141e219..effa29b64f63 100644
--- a/nixos/modules/services/misc/mesos-slave.nix
+++ b/nixos/modules/services/misc/mesos-slave.nix
@@ -213,7 +213,7 @@ in {
         PermissionsStartOnly = true;
       };
       preStart = ''
-        mkdir -m 0700 -p ${cfg.workDir}
+        mkdir -m 0701 -p ${cfg.workDir}
       '';
     };
   };
