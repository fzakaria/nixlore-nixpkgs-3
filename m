From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] sshd: did not compile
Date: Thu, 09 Feb 2017 09:59:14 +0000
Message-ID: <22586.patch.7277ca0af70a@nixpkgs.nixlore.dev>
In-Reply-To: <22586@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586/commits/7277ca0af70a089bb42485798a3f8c7f4b536705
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
