From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] nixos/fail2ban: Enable jails by default
Date: Mon, 09 May 2016 09:37:06 +0000
Message-ID: <15317.patch.e0da216fbdde@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/e0da216fbddef6af63efa507284f11d2d42cbb7c
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With jails defaulting to 'enabled = true', the sshd jail that NixOS
defines will now be enabled.

[Bjørn: tweak commit message]

(cherry picked from commit f16594e18bc6b7a67f1d8072701a980fddf97b8c)
---
 nixos/modules/services/security/fail2ban.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 6288b1b3ba86..1d3e18dcab25 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -138,6 +138,7 @@ in
         findtime = 600
         maxretry = 3
         backend  = systemd
+        enabled  = true
        '';
 
     # Block SSH if there are too many failing connection attempts.
