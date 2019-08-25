From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/36] environment.etc change type: pam.nix
Date: Sun, 25 Aug 2019 18:40:59 +0000
Message-ID: <67458.patch.3bfe3864456c@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/3bfe3864456c623fb431d84436198d25f2fbad9c
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 89e71c5136e4..1ffbcc8f104e 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -475,10 +475,9 @@ let
 
   motd = pkgs.writeText "motd" config.users.motd;
 
-  makePAMService = pamService:
-    { source = pkgs.writeText "${pamService.name}.pam" pamService.text;
-      target = "pam.d/${pamService.name}";
-    };
+  makePAMService = pamService: nameValuePair
+  "pam.d/${pamService.name}"
+  { source = pkgs.writeText "${pamService.name}.pam" pamService.text; };
 
 in
 
@@ -740,7 +739,7 @@ in
     };
 
     environment.etc =
-      mapAttrsToList (n: v: makePAMService v) config.security.pam.services;
+      mapAttrs' (n: v: makePAMService v) config.security.pam.services;
 
     systemd.tmpfiles.rules = optionals
       (any (s: s.updateWtmp) (attrValues config.security.pam.services))
