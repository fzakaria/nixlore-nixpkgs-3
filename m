From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <cillian.deroiste@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/95] sane: environment.variables -> environment.sessionVariables
Date: Thu, 26 Jun 2014 01:45:03 +0000
Message-ID: <3085.patch.e8e48860014f@nixpkgs.nixlore.dev>
In-Reply-To: <3085@nixpkgs.nixlore.dev>
References: <3085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3085/commits/e8e48860014f977e9622928e717d843ff92d0164
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See 13befa3979d6ac98a96880fba9a3239bc333e644 for details
---
 nixos/modules/services/hardware/sane.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index f7b25c187877..bbb59312753c 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -42,7 +42,7 @@ in
   config = mkIf config.hardware.sane.enable {
 
     environment.systemPackages = backends;
-    environment.variables = {
+    environment.sessionVariables = {
       SANE_CONFIG_DIR = mkDefault "${saneConfig}/etc/sane.d";
       LD_LIBRARY_PATH = [ "${saneConfig}/lib/sane" ];
     };
