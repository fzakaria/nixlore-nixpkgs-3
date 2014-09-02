From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/network-interfaces: Warn about using deprecated defaultGateway
Date: Tue, 02 Sep 2014 04:13:42 +0000
Message-ID: <3929.patch.05e1c29c6e2c@nixpkgs.nixlore.dev>
In-Reply-To: <3929@nixpkgs.nixlore.dev>
References: <3929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3929/commits/05e1c29c6e2c99dcb7dc1ec5ab1d540707ff095d
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index c0752f7934f6..cd3e6f072fa9 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -584,6 +584,9 @@ in
         })
       ));
 
+    warnings = optional (cfg.defaultGateway != null)
+      "networking.defaultGateway is deprecated, please use networking.interfaces.<if>.routes4 instead";
+
     boot.kernelModules = [ ]
       ++ optional cfg.enableIPv6 "ipv6"
       ++ optional hasVirtuals "tun"
