From: =?utf-8?q?Philipp_D=C3=B6rfler?= <phdoerfler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/logcheck: replace rm with rm -r to delete the empty logcheck.logfiles.d/
Date: Mon, 11 Dec 2017 10:34:28 +0000
Message-ID: <32562.patch.4b0c9418c039@nixpkgs.nixlore.dev>
In-Reply-To: <32562@nixpkgs.nixlore.dev>
References: <32562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32562/commits/4b0c9418c039de291264506d94872f02f9a18a95
X-GitHub-Login: phdoerfler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #29906
---
 nixos/modules/services/logging/logcheck.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/logging/logcheck.nix b/nixos/modules/services/logging/logcheck.nix
index 2a8ac414720b..a4cab0c94cdc 100644
--- a/nixos/modules/services/logging/logcheck.nix
+++ b/nixos/modules/services/logging/logcheck.nix
@@ -8,7 +8,7 @@ let
   defaultRules = pkgs.runCommand "logcheck-default-rules" {} ''
                    cp -prd ${pkgs.logcheck}/etc/logcheck $out
                    chmod u+w $out
-                   rm $out/logcheck.*
+                   rm -r $out/logcheck.*
                  '';
 
   rulesDir = pkgs.symlinkJoin
