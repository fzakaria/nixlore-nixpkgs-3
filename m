From: "Red Davies" <red@infect.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exim: corrected implementation of services.exim.config
Date: Sat, 07 Jan 2017 01:54:00 +0000
Message-ID: <21727.patch.f6d0172cc2a0@nixpkgs.nixlore.dev>
In-Reply-To: <21727@nixpkgs.nixlore.dev>
References: <21727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21727/commits/f6d0172cc2a03532d1fdd77ce39df9e9c4a12844
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/exim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
index e0890d96a88b..ed76d4c7f758 100644
--- a/nixos/modules/services/mail/exim.nix
+++ b/nixos/modules/services/mail/exim.nix
@@ -72,7 +72,7 @@ in
         exim_group = ${cfg.group}
         exim_path = /var/setuid-wrappers/exim
         spool_directory = ${cfg.spoolDir}
-        ${cfg.config}
+        .include ${cfg.config}
       '';
       systemPackages = [ exim ];
     };
