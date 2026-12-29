From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postfix-tlspol: fix SecureBits
Date: Tue, 29 Dec 2026 15:45:08 +0000
Message-ID: <608979.patch.cd21a51e3be6@nixpkgs.nixlore.dev>
In-Reply-To: <608979@nixpkgs.nixlore.dev>
References: <608979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608979/commits/cd21a51e3be61cde1a8ac4081b849e8310a333bc
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/mail/postfix-tlspol.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/mail/postfix-tlspol.nix b/nixos/modules/services/mail/postfix-tlspol.nix
index af8d56e4415b..e954af125d34 100644
--- a/nixos/modules/services/mail/postfix-tlspol.nix
+++ b/nixos/modules/services/mail/postfix-tlspol.nix
@@ -245,10 +245,7 @@ in
             "~@privileged @resources"
           ];
           SystemCallErrorNumber = "EPERM";
-          SecureBits = [
-            "noroot"
-            "noroot-locked"
-          ];
+          SecureBits = "noroot noroot-locked";
           WorkingDirectory = "/var/cache/postfix-tlspol";
           UMask = "0077";
         };
