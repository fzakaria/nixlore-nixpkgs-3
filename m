From: "Kai Wohlfahrt" <kjw53@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] kerberos-server: Fix sbin paths
Date: Thu, 27 Dec 2018 17:13:45 +0000
Message-ID: <52983.patch.dfdd3482065c@nixpkgs.nixlore.dev>
In-Reply-To: <52983@nixpkgs.nixlore.dev>
References: <52983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52983/commits/dfdd3482065c0b10b8bbd1955e74c8e092230a02
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tcpd doesn't have sbin anymore (so it was broken), and heimdal just symlinks to
bin.
---
 nixos/modules/services/system/kerberos.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/system/kerberos.nix b/nixos/modules/services/system/kerberos.nix
index e2c45ed64ac0..e6cfd0a8289c 100644
--- a/nixos/modules/services/system/kerberos.nix
+++ b/nixos/modules/services/system/kerberos.nix
@@ -60,5 +60,4 @@ in
       script = "${heimdalFull}/libexec/heimdal/kpasswdd";
     };
   };
-
 }
