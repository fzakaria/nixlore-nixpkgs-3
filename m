From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix udisks service, since now /media is not created on activation
Date: Thu, 22 May 2014 10:01:57 +0000
Message-ID: <2716.patch.5597ae13960e@nixpkgs.nixlore.dev>
In-Reply-To: <2716@nixpkgs.nixlore.dev>
References: <2716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2716/commits/5597ae13960e155a65848c1d5c2fbe591e1f14bb
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/udisks.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/udisks.nix b/nixos/modules/services/hardware/udisks.nix
index c9d11bcfc687..06d0d5a82dd9 100644
--- a/nixos/modules/services/hardware/udisks.nix
+++ b/nixos/modules/services/hardware/udisks.nix
@@ -36,6 +36,7 @@ with lib;
 
     system.activationScripts.udisks =
       ''
+        mkdir -m 0755 -p /media
         mkdir -m 0755 -p /var/lib/udisks
       '';
 
