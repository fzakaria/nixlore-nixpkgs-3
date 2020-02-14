From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] nixos/StevenBlack: added example to whitelist option
Date: Fri, 14 Feb 2020 13:11:23 +0000
Message-ID: <80113.patch.7c68c32673b0@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/7c68c32673b0c1f26032d4c7a1b9dbe415bac0de
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/StevenBlack-hosts.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
index cf825620f067..95fceab80b81 100644
--- a/nixos/modules/services/networking/StevenBlack-hosts.nix
+++ b/nixos/modules/services/networking/StevenBlack-hosts.nix
@@ -19,8 +19,12 @@ with lib;
 
     };
     whitelist = mkOption {
-      description = "List of hosts to allow,one host per line.";
+      description = "List of hosts names to allow,one host per line.";
       default = "";
+      example = ''
+        site.to.allow.example
+        another.to.allow.example.com
+      '';
       type = types.lines;
 
     };
