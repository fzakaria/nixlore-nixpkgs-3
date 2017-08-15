From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] graphite: fix carbon services
Date: Tue, 15 Aug 2017 14:21:50 +0000
Message-ID: <28297.patch.fd3ece629cd9@nixpkgs.nixlore.dev>
In-Reply-To: <28297@nixpkgs.nixlore.dev>
References: <28297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28297/commits/fd3ece629cd9034fef26c090629d8df1585d2b81
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/graphite.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index d4e51b425bda..05cf63d88456 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -417,7 +417,8 @@ in {
           ExecStart = "${pkgs.pythonPackages.twisted}/bin/twistd ${carbonOpts name}";
           User = "graphite";
           Group = "graphite";
-          PIDFile="/run/${name}/${name}.pid";
+          PIDFile = "/run/${name}/${name}.pid";
+          RuntimeDirectory = name;
         };
         preStart = mkPidFileDir name;
       };
@@ -433,7 +434,8 @@ in {
           ExecStart = "${pkgs.pythonPackages.twisted}/bin/twistd ${carbonOpts name}";
           User = "graphite";
           Group = "graphite";
-          PIDFile="/run/${name}/${name}.pid";
+          PIDFile = "/run/${name}/${name}.pid";
+          RuntimeDirectory = name;
         };
         preStart = mkPidFileDir name;
       };
