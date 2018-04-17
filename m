From: "Lasse Blaauwbroek" <LasseBlaauwbroek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix ddclient extraConfig
Date: Tue, 17 Apr 2018 23:02:28 +0000
Message-ID: <39092.patch.ba0ba6dc7934@nixpkgs.nixlore.dev>
In-Reply-To: <39092@nixpkgs.nixlore.dev>
References: <39092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39092/commits/ba0ba6dc7934a6b4cc5d4090739a3a1c839afe67
X-GitHub-Login: LasseBlaauwbroek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The the extraConfig variable is added below the domain variable in the ddclient config file. The domain variable should always be last.
---
 nixos/modules/services/networking/ddclient.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index 9e56545f746c..0f7cc4300479 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -20,8 +20,8 @@ let
     wildcard=YES
     quiet=${boolToStr cfg.quiet}
     verbose=${boolToStr cfg.verbose}
-    ${cfg.domain}
     ${cfg.extraConfig}
+    ${cfg.domain}
   '';
 
 in
