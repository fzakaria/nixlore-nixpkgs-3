From: "Robbin C" <robbinch33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change argument --port to --listen in nix-serve.nix
Date: Fri, 13 Nov 2015 13:29:18 +0000
Message-ID: <11005.patch.c75d1e761ad9@nixpkgs.nixlore.dev>
In-Reply-To: <11005@nixpkgs.nixlore.dev>
References: <11005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11005/commits/c75d1e761ad94fdd7100fc23eb0555061150aa11
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nix-serve.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
index 4f8b9357a828..880a1d361dfe 100644
--- a/nixos/modules/services/networking/nix-serve.nix
+++ b/nixos/modules/services/networking/nix-serve.nix
@@ -56,7 +56,7 @@ in
 
       serviceConfig = {
         ExecStart = "${pkgs.nix-serve}/bin/nix-serve " +
-          "--port ${cfg.bindAddress}:${toString cfg.port} ${cfg.extraParams}";
+          "--listen ${cfg.bindAddress}:${toString cfg.port} ${cfg.extraParams}";
         User = "nix-serve";
         Group = "nogroup";
       };
