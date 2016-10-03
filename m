From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.acme: make timer persistent
Date: Mon, 03 Oct 2016 17:35:33 +0000
Message-ID: <19201.patch.16234769046a@nixpkgs.nixlore.dev>
In-Reply-To: <19201@nixpkgs.nixlore.dev>
References: <19201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19201/commits/16234769046a1edb4451fbdf0745c09a6c158527
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sure that if the system was powered off when the timer was
supposed to trigger, it will run the next time the system boots up.
---
 nixos/modules/security/acme.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 1a2b8779e007..12736e57b4a6 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -282,6 +282,7 @@ in
           timerConfig = {
             OnCalendar = cfg.renewInterval;
             Unit = "acme-${cert}.service";
+            Persistent = "yes";
           };
         })
       );
