From: "Fakhreddine Boussarsar" <fakhreddine.boussarsar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exclude tracefs from datadog disk checks to avoid permission warnings
Date: Mon, 05 Mar 2018 10:57:02 +0000
Message-ID: <36333.patch.d78ae51f9441@nixpkgs.nixlore.dev>
In-Reply-To: <36333@nixpkgs.nixlore.dev>
References: <36333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36333/commits/d78ae51f94418e0a1c083978cfc78f99c76a2fed
X-GitHub-Login: fboussarsar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/dd-agent/dd-agent.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/dd-agent/dd-agent.nix b/nixos/modules/services/monitoring/dd-agent/dd-agent.nix
index beaa2c01b298..7a5e3a23f6ff 100644
--- a/nixos/modules/services/monitoring/dd-agent/dd-agent.nix
+++ b/nixos/modules/services/monitoring/dd-agent/dd-agent.nix
@@ -56,6 +56,8 @@ let
 
     instances:
       - use_mount: no
+    excluded_filesystems:
+      - tracefs
   '';
   
   networkConfig = pkgs.writeText "network.yaml" ''
