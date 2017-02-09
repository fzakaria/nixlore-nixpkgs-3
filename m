From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] sshd: did not compile
Date: Thu, 09 Feb 2017 09:59:01 +0000
Message-ID: <22586.patch.0872e7313afa@nixpkgs.nixlore.dev>
In-Reply-To: <22586@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586/commits/0872e7313afaa8ce23a202020a2e24ae722e6c2f
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 563f33b08a64..731f31a7b632 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -318,7 +318,7 @@ in
 
       };
 
-    networking.firewall.allowedTCPPorts = if cfg.firewallOpenPorts then cfg.ports else [];
+    networking.firewall.allowedTCPPorts = if cfg.openInFirewall then cfg.ports else [];
 
     security.pam.services.sshd =
       { startSession = true;
