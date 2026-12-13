From: "daroche" <him@daroche.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/minecraft-server: slightly loosen systemd unit hardening
Date: Sun, 13 Dec 2026 10:45:58 +0000
Message-ID: <601792.patch.f7ad0f967d3d@nixpkgs.nixlore.dev>
In-Reply-To: <601792@nixpkgs.nixlore.dev>
References: <601792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601792/commits/f7ad0f967d3df55ea00f812d00d12fdc458d5c29
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/minecraft-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index 9b01d1f25bf2..f0b2bc0534fa 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -267,6 +267,7 @@ in
           "~@setuid"
           "~@privileged"
         ];
+        SystemCallErrorNumber = "EPERM";
         UMask = "0077";
       };
 
