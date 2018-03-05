From: "Fakhreddine Boussarsar" <fakhreddine.boussarsar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dd-agent: Excluding tracefs from disk checks The agent generates a lot of warning logs due to permission issues on tracefs
Date: Mon, 05 Mar 2018 11:37:45 +0000
Message-ID: <36335.patch.5e4909ba0b1b@nixpkgs.nixlore.dev>
In-Reply-To: <36335@nixpkgs.nixlore.dev>
References: <36335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36335/commits/5e4909ba0b1b55e6fe22c56b155ddd267e73b8ff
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
