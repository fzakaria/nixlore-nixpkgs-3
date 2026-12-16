From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oxidized: delay restarts triggered due to the restart policy
Date: Wed, 16 Dec 2026 12:53:03 +0000
Message-ID: <603189.patch.f4d050115efa@nixpkgs.nixlore.dev>
In-Reply-To: <603189@nixpkgs.nixlore.dev>
References: <603189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603189/commits/f4d050115efa0d2100b1dd52c61644ca1ad7da49
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default when Oxidized fails to start it attempts another restart after
just 100ms and exhausts its start-limit after just five attempts.

In our case sometimes luck has it that the NetBox API we rely on is still
stuck in migrations and Oxidized chokes on the HTML error page of the
reverse proxy.

(cherry picked from commit 0bf9fda360dbee6d85e5ac97a93d519c11e4968a)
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
