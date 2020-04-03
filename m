From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/sympa: fix outgoing messaging
Date: Fri, 03 Apr 2020 18:23:46 +0000
Message-ID: <84202.patch.5edcadc735b0@nixpkgs.nixlore.dev>
In-Reply-To: <84202@nixpkgs.nixlore.dev>
References: <84202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84202/commits/5edcadc735b0e64204ab4d49493a886d803b3b74
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because ProtectKernelModules implies NoNewPrivileges, postfix's sendmail
executable, which is setgid, wasn't able to send mail.

(cherry picked from commit fdc36e2c89759db3bbf9d5fe2648c31b7988dbca)
---
 nixos/modules/services/mail/sympa.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
index 7b9c37aba208..0cad09927b2f 100644
--- a/nixos/modules/services/mail/sympa.nix
+++ b/nixos/modules/services/mail/sympa.nix
@@ -25,8 +25,6 @@ let
     StateDirectory = "sympa";
     ProtectHome = true;
     ProtectSystem = "full";
-    ProtectKernelTunables = true;
-    ProtectKernelModules = true;
     ProtectControlGroups = true;
   };
 
