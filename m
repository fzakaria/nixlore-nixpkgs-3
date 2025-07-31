From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Update nixos/modules/services/security/fail2ban-dashboard.nix
Date: Thu, 31 Jul 2025 08:49:41 +0000
Message-ID: <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/c93224d0bc9f3d31cb39d316c9d7df1a32f9c986
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/services/security/fail2ban-dashboard.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
index 7cc65101b236..ecaac3aeee50 100644
--- a/nixos/modules/services/security/fail2ban-dashboard.nix
+++ b/nixos/modules/services/security/fail2ban-dashboard.nix
@@ -89,6 +89,11 @@ in
       }
     ];
 
+    services.fail2ban-dashboard.settings = {
+      socket = lib.mkDefault config.services.fail2ban.daemonSettings.Definition.socket;
+      cache-dir = lib.mkDefault "/var/cache/fail2ban-dashboard";
+    };
+
     systemd.services.fail2ban-dashboard = {
       description = "Web dashboard for fail2ban";
       wantedBy = [ "multi-user.target" ];
