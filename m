From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "nixos/displayManagers/auto: allow root auto-login"
Date: Sat, 08 Sep 2018 21:19:14 +0000
Message-ID: <46396.patch.1c6f3cbf6ef1@nixpkgs.nixlore.dev>
In-Reply-To: <46396@nixpkgs.nixlore.dev>
References: <46396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46396/commits/1c6f3cbf6ef1c875ce94bf1b18f1a9f5dd10db7a
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5f72169b03756c147fe9c961beeaa5199bc440f1.
---
 .../modules/services/x11/display-managers/auto.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/auto.nix b/nixos/modules/services/x11/display-managers/auto.nix
index a9a96bcb8c31..d2aae64bf225 100644
--- a/nixos/modules/services/x11/display-managers/auto.nix
+++ b/nixos/modules/services/x11/display-managers/auto.nix
@@ -47,20 +47,6 @@ in
       defaultUser = cfg.user;
     };
 
-    # lightdm by default doesn't allow auto login for root, which is
-    # required by some nixos tests. Override it here.
-    security.pam.services.lightdm-autologin.text = lib.mkForce ''
-        auth     requisite pam_nologin.so
-        auth     required  pam_succeed_if.so quiet
-        auth     required  pam_permit.so
-
-        account  include   lightdm
-
-        password include   lightdm
-
-        session  include   lightdm
-    '';
-
   };
 
 }
