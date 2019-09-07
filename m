From: "Dmitriy Volkov" <wldhx@wldhx.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sks: TimeoutStartSec = 1h
Date: Sat, 07 Sep 2019 00:38:41 +0000
Message-ID: <68238.patch.561071f181d5@nixpkgs.nixlore.dev>
In-Reply-To: <68238@nixpkgs.nixlore.dev>
References: <68238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68238/commits/561071f181d514d336dfe2c2c0b018d496353308
X-GitHub-Login: wldhx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial keydump import timeouts otherwise.
---
 nixos/modules/services/security/sks.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/sks.nix b/nixos/modules/services/security/sks.nix
index 064a6882a158..ef670e6d24c6 100644
--- a/nixos/modules/services/security/sks.nix
+++ b/nixos/modules/services/security/sks.nix
@@ -138,6 +138,7 @@ in {
           User = "sks";
           Group = "sks";
           Restart = "always";
+          TimeoutStartSec = "1h";
           ExecStart = "${sksPkg}/bin/sks db -hkp_address ${hkpAddress} -hkp_port ${hkpPort}";
         };
       };
