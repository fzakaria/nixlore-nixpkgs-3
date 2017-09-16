From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tinydns: default data to empty string
Date: Sat, 16 Sep 2017 01:48:37 +0000
Message-ID: <29450.patch.735b41c34f78@nixpkgs.nixlore.dev>
In-Reply-To: <29450@nixpkgs.nixlore.dev>
References: <29450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29450/commits/735b41c34f78dc7781cd85d0be6636239af78c4f
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(not strictly required to start the service)
---
 nixos/modules/services/networking/tinydns.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
index a60a820a09e5..184888ef05da 100644
--- a/nixos/modules/services/networking/tinydns.nix
+++ b/nixos/modules/services/networking/tinydns.nix
@@ -15,6 +15,7 @@ with lib;
 
       data = mkOption {
         type = types.lines;
+        default = "";
         description = "The DNS data to serve, in the format described by tinydns-data(8)";
       };
 
