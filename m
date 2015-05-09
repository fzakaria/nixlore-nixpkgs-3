From: "Jascha Geerds" <jg@ekby.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] taskserver: Fix service preStart
Date: Sat, 09 May 2015 06:16:47 +0000
Message-ID: <7771.patch.191f932ea1f6@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771/commits/191f932ea1f693f7f8fe3e0678b17edb23dbc24f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/taskserver.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/taskserver.nix b/nixos/modules/services/misc/taskserver.nix
index 2cea4d543c40..665b5ef6b215 100644
--- a/nixos/modules/services/misc/taskserver.nix
+++ b/nixos/modules/services/misc/taskserver.nix
@@ -208,6 +208,7 @@ in {
 
       preStart = ''
         mkdir -p ${cfg.dataDir}
+        chown ${cfg.user}:${cfg.group} "${cfg.dataDir}"
       '';
 
       environment = {
