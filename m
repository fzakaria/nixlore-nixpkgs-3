From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] nixos/goeland: fix default schedule
Date: Fri, 01 Jan 2027 23:56:09 +0000
Message-ID: <610364.patch.c48c9948e95a@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/c48c9948e95afea2f7a7297e076a57f63e2824bf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/mail/goeland.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
index b6f5e8ae2fc4..b22dcf468a78 100644
--- a/nixos/modules/services/mail/goeland.nix
+++ b/nixos/modules/services/mail/goeland.nix
@@ -22,7 +22,7 @@ in
     };
     schedule = lib.mkOption {
       type = lib.types.str;
-      default = "12h";
+      default = "*-*-* 00/12:00:00";
       example = "Mon, 00:00:00";
       description = "How often to run goeland, in systemd time format.";
     };
