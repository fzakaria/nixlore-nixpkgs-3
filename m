From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix ssh config in nova image
Date: Sat, 07 Oct 2017 07:08:04 +0000
Message-ID: <30182.patch.db6fa826e337@nixpkgs.nixlore.dev>
In-Reply-To: <30182@nixpkgs.nixlore.dev>
References: <30182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30182/commits/db6fa826e33717605d57ed141799475b5e4469f0
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nova-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nova-config.nix b/nixos/modules/virtualisation/nova-config.nix
index c865cf451e40..8e2bd74e893a 100644
--- a/nixos/modules/virtualisation/nova-config.nix
+++ b/nixos/modules/virtualisation/nova-config.nix
@@ -24,7 +24,7 @@ with lib;
     # Allow root logins
     services.openssh = {
       enable = true;
-      permitRootLogin = "prohibit-password";
+      permitRootLogin = "without-password";
       passwordAuthentication = mkDefault false;
     };
 
