From: "Louis Taylor" <louis@kragniz.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use 127.0.1.1 instead
Date: Sat, 03 Mar 2018 19:09:37 +0000
Message-ID: <36261.patch.8d1b1af439ae@nixpkgs.nixlore.dev>
In-Reply-To: <36261@nixpkgs.nixlore.dev>
References: <36261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36261/commits/8d1b1af439ae5c8b67d5ce683a396bc616aeb3b1
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index fcd80da4cb02..612f97f9f2d1 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -222,7 +222,7 @@ in
           in
           ''
             ${optionalString cfg.hostnameInHosts ''
-              127.0.0.1 ${cfg.hostName}
+              127.0.1.1 ${cfg.hostName}
               ${optionalString cfg.enableIPv6 ''
                 ::1 ${userLocalHosts6} ${cfg.hostName}
               ''}
