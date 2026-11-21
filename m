From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] nixos/oxidized: delay restarts triggered due to the restart policy
Date: Sat, 21 Nov 2026 12:32:12 +0000
Message-ID: <591265.patch.0bf9fda360db@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/0bf9fda360dbee6d85e5ac97a93d519c11e4968a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default when Oxidized fails to start it attempts another restart after
just 100ms and exhausts its start-limit after just five attempts.

In our case sometimes luck has it that the NetBox API we rely on is still
stuck in migrations and Oxidized chokes on the HTML error page of the
reverse proxy.
---
 nixos/modules/services/admin/oxidized.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/admin/oxidized.nix b/nixos/modules/services/admin/oxidized.nix
index d6c9496b48c5..34627bf73ff5 100644
--- a/nixos/modules/services/admin/oxidized.nix
+++ b/nixos/modules/services/admin/oxidized.nix
@@ -245,6 +245,7 @@ in
         WorkingDirectory = cfg.dataDir;
         KillSignal = "SIGKILL";
         PIDFile = "${cfg.dataDir}/.config/oxidized/pid";
+        RestartSec = "15s";
       };
     };
   };
