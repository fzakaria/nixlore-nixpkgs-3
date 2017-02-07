From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos.chrony: remove generatecommandkey option
Date: Tue, 07 Feb 2017 17:04:52 +0000
Message-ID: <22524.patch.9293f86bf212@nixpkgs.nixlore.dev>
In-Reply-To: <22524@nixpkgs.nixlore.dev>
References: <22524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22524/commits/9293f86bf212fe3f713f45252bcb708803c82c3b
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's deprecated and no longer used.
---
 nixos/modules/services/networking/chrony.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/chrony.nix b/nixos/modules/services/networking/chrony.nix
index 9741c039cbc8..9bf266b38054 100644
--- a/nixos/modules/services/networking/chrony.nix
+++ b/nixos/modules/services/networking/chrony.nix
@@ -23,7 +23,6 @@ let
     driftfile ${stateDir}/chrony.drift
 
     keyfile ${keyFile}
-    generatecommandkey
 
     ${optionalString (!config.time.hardwareClockInLocalTime) "rtconutc"}
 
