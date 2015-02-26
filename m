From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Set MAIL to mailspool
Date: Thu, 26 Feb 2015 16:16:36 +0000
Message-ID: <6571.patch.aa43b73f203e@nixpkgs.nixlore.dev>
In-Reply-To: <6571@nixpkgs.nixlore.dev>
References: <6571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6571/commits/aa43b73f203e966abc50bd4964e04e018eb7cb96
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postfix.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index b84c63e6421d..6d1c6a84fd4b 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -329,6 +329,11 @@ in
 
       # This makes comfortable for root to run 'postqueue' for example.
       systemPackages = [ pkgs.postfix ];
+
+      # This is where postfix delivers local mail.
+      variables = {
+        MAIL = "/var/spool/mail/$USER";
+      };
     };
 
     services.mail.sendmailSetuidWrapper = mkIf config.services.postfix.setSendmail {
