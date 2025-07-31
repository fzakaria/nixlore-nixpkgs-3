From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Update nixos/modules/services/security/fail2ban-dashboard.nix
Date: Thu, 31 Jul 2025 08:49:36 +0000
Message-ID: <429780.patch.81e24bbe34ed@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/81e24bbe34ed5e78a08d61d33f26c23f774a706f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250731084936.EAatrzHYiaXdoFBJNzqNfHtW7UQbslsAGxoAckPc-6A@z>

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/services/security/fail2ban-dashboard.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
index 1ba4b51367fc..76b3a8713aa1 100644
--- a/nixos/modules/services/security/fail2ban-dashboard.nix
+++ b/nixos/modules/services/security/fail2ban-dashboard.nix
@@ -36,10 +36,12 @@ in
 
     systemd.services.fail2ban-dashboard = {
       description = "Web dashboard for fail2ban";
-      requires = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       after = [ "fail2ban.socket" ];
-      requires = [ "fail2ban.socket" ];
+      requires = [
+        "network.target"
+        "fail2ban.socket" 
+      ];
 
       partOf = lib.optional config.networking.firewall.enable "firewall.service";
 
