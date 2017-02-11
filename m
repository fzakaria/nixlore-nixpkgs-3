From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: set file descriptor limit to 8192, fixes #22454
Date: Sat, 11 Feb 2017 03:00:40 +0000
Message-ID: <22647.patch.d4766e789b90@nixpkgs.nixlore.dev>
In-Reply-To: <22647@nixpkgs.nixlore.dev>
References: <22647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22647/commits/d4766e789b9020a68e16080a2ef969bf21f79445
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the value is recommended for production use
a warning is produced when not set
---
 nixos/modules/services/web-servers/caddy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
index 619e0f90b124..a49838c876f9 100644
--- a/nixos/modules/services/web-servers/caddy.nix
+++ b/nixos/modules/services/web-servers/caddy.nix
@@ -61,6 +61,7 @@ in
         User = "caddy";
         Group = "caddy";
         AmbientCapabilities = "cap_net_bind_service";
+        LimitNOFILE = 8192;
       };
     };
 
