From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix missing ; after merge
Date: Sun, 22 Oct 2017 12:40:20 +0000
Message-ID: <30685.patch.8137cf288ba3@nixpkgs.nixlore.dev>
In-Reply-To: <30685@nixpkgs.nixlore.dev>
References: <30685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30685/commits/8137cf288ba372519539f7519c135732078d355f
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postfix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index b8c646ec4de2..867c0ea6761c 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -63,7 +63,7 @@ let
     relayhost            = if cfg.relayHost == "" then "" else
                              if cfg.lookupMX
                              then "${cfg.relayHost}:${toString cfg.relayPort}"
-                             else "[${cfg.relayHost}]:${toString cfg.relayPort}"
+                             else "[${cfg.relayHost}]:${toString cfg.relayPort}";
 
     mail_spool_directory = "/var/spool/mail/";
     setgid_group         = setgidGroup;
