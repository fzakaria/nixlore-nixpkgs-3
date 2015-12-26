From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fail2ban:Enable jails by default
Date: Sat, 26 Dec 2015 15:54:30 +0000
Message-ID: <11958.patch.d8246d96e6ba@nixpkgs.nixlore.dev>
In-Reply-To: <11958@nixpkgs.nixlore.dev>
References: <11958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11958/commits/d8246d96e6baec3e4a24b452644a8563a4ea7624
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
