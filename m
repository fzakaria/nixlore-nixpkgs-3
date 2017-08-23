From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tor: default of IsolateClientAddr in SocksPort was inverted
Date: Wed, 23 Aug 2017 22:23:06 +0000
Message-ID: <28522.patch.3e4e67174a7f@nixpkgs.nixlore.dev>
In-Reply-To: <28522@nixpkgs.nixlore.dev>
References: <28522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28522/commits/3e4e67174a7fe912cdc54ae50f39657358887b54
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 3f1450ebfbd7..887a2e8c5151 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -21,8 +21,8 @@ let
   ''
   # Client connection config
   + optionalString cfg.client.enable  ''
-    SOCKSPort ${cfg.client.socksListenAddress} IsolateDestAddr
-    SOCKSPort ${cfg.client.socksListenAddressFaster}
+    SOCKSPort ${cfg.client.socksListenAddress}
+    SOCKSPort ${cfg.client.socksListenAddressFaster} NoIsolateClientAddr
     ${opt "SocksPolicy" cfg.client.socksPolicy}
   ''
   # Relay config
