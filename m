From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] modules/sshd: firewallOpenPorts -> openInFirewall
Date: Thu, 09 Feb 2017 09:59:13 +0000
Message-ID: <22586.patch.ea14eacd4f1f@nixpkgs.nixlore.dev>
In-Reply-To: <22586@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586/commits/ea14eacd4f1fa514c399f96b907765f2479a125a
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index e3a651440220..563f33b08a64 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -128,13 +128,13 @@ in
         '';
       };
 
-      firewallOpenPorts = mkOption {
+      openInFirewall = mkOption {
         type = types.bool;
         default = true;
         description = ''
           Specifies whether the ports the SSH daemon listens on must
-          be enabled in the firewall. Remember to open at least some
-          of them.
+          be enabled in the firewall. If set to false, at least some
+          of them must be open using the firewall module.
         '';
       };
 
