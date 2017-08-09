From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tor: seperate hidden service port by newline
Date: Wed, 09 Aug 2017 17:19:24 +0000
Message-ID: <28081.patch.42cff6c66d44@nixpkgs.nixlore.dev>
In-Reply-To: <28081@nixpkgs.nixlore.dev>
References: <28081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28081/commits/42cff6c66d44601a6fe8e0792535a7dc48ece7fa
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 035e577d86aa..9c9841131bf6 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -51,7 +51,7 @@ let
 
   hiddenServices = concatStrings (mapAttrsToList (hiddenServiceDir: hs:
     let
-      hsports = concatStrings (map mkHiddenServicePort hs.hiddenServicePorts);
+      hsports = concatStringsSep "\n" (map mkHiddenServicePort hs.hiddenServicePorts);
     in
       "HiddenServiceDir ${hiddenServiceDir}\n${hsports}\n${hs.extraConfig}\n"
     ) cfg.hiddenServices);
