From: "Andrey Arapov" <arno@nixaid.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx service improvements
Date: Mon, 19 Jan 2015 09:52:40 +0000
Message-ID: <5846.patch.b1b9efdbe1ea@nixpkgs.nixlore.dev>
In-Reply-To: <5846@nixpkgs.nixlore.dev>
References: <5846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5846/commits/b1b9efdbe1eadd771e08aa0b4aa05e679115db3c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding Restart, RestartSec, StartLimitInterval to ensure that the service
is started in case if it can't assign (bind) the address as often it takes longer
for the network (e.g. dhcpcd) to get the IP assigned.
---
 nixos/modules/services/web-servers/nginx/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 0af1b58b7cae..0f21ef012639 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -102,6 +102,9 @@ in
         '';
       serviceConfig = {
         ExecStart = "${nginx}/bin/nginx -c ${configFile} -p ${cfg.stateDir}";
+        Restart = "on-failure";
+        RestartSec = "10s";
+        StartLimitInterval = "1min";
       };
     };
 
