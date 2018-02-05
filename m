From: =?utf-8?q?Philipp_D=C3=B6rfler?= <phdoerfler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Wrapped ${mailbox.name} in "s to allow for space in mailbox names.
Date: Mon, 05 Feb 2018 16:11:25 +0000
Message-ID: <34629.patch.35441b52d97f@nixpkgs.nixlore.dev>
In-Reply-To: <34629@nixpkgs.nixlore.dev>
References: <34629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34629/commits/35441b52d97fa66b377488760c807a45660df8e9
X-GitHub-Login: phdoerfler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/dovecot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 18101a312254..c5cb06cf54e2 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -104,7 +104,7 @@ let
   };
 
   mailboxConfig = mailbox: ''
-    mailbox ${mailbox.name} {
+    mailbox "${mailbox.name}" {
       auto = ${toString mailbox.auto}
   '' + optionalString (mailbox.specialUse != null) ''
       special_use = \${toString mailbox.specialUse}
