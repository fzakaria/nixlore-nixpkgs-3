From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] opensmtpd service: remove redundant wants network.target
Date: Wed, 26 Oct 2016 01:08:32 +0000
Message-ID: <19874.patch.ab1e216942a2@nixpkgs.nixlore.dev>
In-Reply-To: <19874@nixpkgs.nixlore.dev>
References: <19874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19874/commits/ab1e216942a227d00ac8aaad84df6483335b14d1
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already part of normal bootup.
---
 nixos/modules/services/mail/opensmtpd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
index f048a382ca42..5856b4697553 100644
--- a/nixos/modules/services/mail/opensmtpd.nix
+++ b/nixos/modules/services/mail/opensmtpd.nix
@@ -102,7 +102,6 @@ in {
       };
     in {
       wantedBy = [ "multi-user.target" ];
-      wants = [ "network.target" ];
       after = [ "network.target" ];
       preStart = ''
         mkdir -p /var/spool/smtpd
