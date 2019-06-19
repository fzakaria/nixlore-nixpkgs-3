From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos: only trigger restarts on /etc/hosts if present
Date: Wed, 19 Jun 2019 22:37:22 +0000
Message-ID: <63541.patch.d3adf89a4db6@nixpkgs.nixlore.dev>
In-Reply-To: <63541@nixpkgs.nixlore.dev>
References: <63541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63541/commits/d3adf89a4db67190374df3e3ece5a85772f030f4
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a system with nss-myhostname configured, as it is by default on
NixOS, /etc/hosts is not necessary for most people. Although NixOS
currently creates it unconditionally, this patch allows for setting
`environment.etc.hosts.enable = false`, and also clears the way for
NixOS to someday not create the file in the first place.
---
 nixos/modules/services/networking/dnsmasq.nix | 2 +-
 nixos/modules/services/system/nscd.nix        | 3 +--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index 714a5903bff1..55b0234be5b6 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -123,7 +123,7 @@ in
           ProtectHome = true;
           Restart = if cfg.alwaysKeepRunning then "always" else "on-failure";
         };
-        restartTriggers = [ config.environment.etc.hosts.source ];
+        restartTriggers = optional ((config.environment.etc).hosts.enable or false) config.environment.etc.hosts.source;
     };
   };
 }
diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index fd1570d11980..92181bff640e 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -59,10 +59,9 @@ in
           '';
 
         restartTriggers = [
-          config.environment.etc.hosts.source
           config.environment.etc."nsswitch.conf".source
           config.environment.etc."nscd.conf".source
-        ];
+        ] ++ optional ((config.environment.etc).hosts.enable or false) config.environment.etc.hosts.source;
 
         serviceConfig =
           { ExecStart = "@${pkgs.glibc.bin}/sbin/nscd nscd";
