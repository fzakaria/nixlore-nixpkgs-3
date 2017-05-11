From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] salt-minion: link to configuration documentation
Date: Thu, 11 May 2017 01:28:17 +0000
Message-ID: <25696.patch.ad67c286e162@nixpkgs.nixlore.dev>
In-Reply-To: <25696@nixpkgs.nixlore.dev>
References: <25696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25696/commits/ad67c286e1626b44502984b11ac6f866e4fa19b2
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/admin/salt/minion.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/admin/salt/minion.nix b/nixos/modules/services/admin/salt/minion.nix
index 150e2ffa4031..9ecefb32cfa8 100644
--- a/nixos/modules/services/admin/salt/minion.nix
+++ b/nixos/modules/services/admin/salt/minion.nix
@@ -26,7 +26,11 @@ in
       configuration = mkOption {
         type = types.attrs;
         default = {};
-        description = "Salt minion configuration as Nix attribute set.";
+        description = ''
+          Salt minion configuration as Nix attribute set.
+          See <link xlink:href="https://docs.saltstack.com/en/latest/ref/configuration/minion.html"/>                                                                                                 
+          for details.          
+        '';
       };
     };
   };
