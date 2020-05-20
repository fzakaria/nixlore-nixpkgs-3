From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/earlyoom: setup `systembus-notify` when `enableNotification`
Date: Wed, 20 May 2020 16:43:18 +0000
Message-ID: <88443.patch.5742bdeb6aca@nixpkgs.nixlore.dev>
In-Reply-To: <88443@nixpkgs.nixlore.dev>
References: <88443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88443/commits/5742bdeb6aca9f90b03f653ec41b002c8904a0dd
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/earlyoom.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 7d6c4cd7f2ea..c6a001d30eeb 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -118,5 +118,7 @@ in
         '';
       };
     };
+
+    environment.systemPackages = optional ecfg.enableNotifications pkgs.systembus-notify;
   };
 }
