From: "liamthexpl0rer" <liamthexpl0rer@l14mx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/duplicati: fix file permissions
Date: Thu, 17 Dec 2026 21:38:31 +0000
Message-ID: <603948.patch.0295ebad3d6e@nixpkgs.nixlore.dev>
In-Reply-To: <603948@nixpkgs.nixlore.dev>
References: <603948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603948/commits/0295ebad3d6e3a39869044bf17e0c8489b3d099b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26c09d1aacc736ee39b243bb1083f3ab8e860f04)
---
 nixos/modules/services/backup/duplicati.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/duplicati.nix b/nixos/modules/services/backup/duplicati.nix
index 7ee92591d35a..97c95d83b05b 100644
--- a/nixos/modules/services/backup/duplicati.nix
+++ b/nixos/modules/services/backup/duplicati.nix
@@ -111,6 +111,7 @@ in
           Group = "duplicati";
           ExecStart = "${cfg.package}/bin/duplicati-server --webservice-interface=${cfg.interface} --webservice-port=${toString cfg.port} --server-datafolder=${cfg.dataDir} --parameters-file=${parametersFile}";
           Restart = "on-failure";
+          StateDirectoryMode = "0700";
         }
         (lib.mkIf (cfg.dataDir == "/var/lib/duplicati") {
           StateDirectory = "duplicati";
