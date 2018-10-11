From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nftables: check ruleset syntax during build
Date: Thu, 11 Oct 2018 09:14:56 +0000
Message-ID: <48201.patch.dee022333174@nixpkgs.nixlore.dev>
In-Reply-To: <48201@nixpkgs.nixlore.dev>
References: <48201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48201/commits/dee0223331742c73b2fb6b9e18442b7cd4780580
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nftables.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index ad7c013a5449..db1e34d16138 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -110,10 +110,15 @@ in
       wantedBy = [ "multi-user.target" ];
       reloadIfChanged = true;
       serviceConfig = let
+        # Check whether the file is syntactically valid
+        checkedRulesetFile = pkgs.runCommand "nftables-rules-checked"
+          { src = cfg.rulesetFile; }
+          ''${pkgs.nftables}/bin/nft -c -f "$src" && cp $src $out'';
+
         rulesScript = pkgs.writeScript "nftables-rules" ''
           #! ${pkgs.nftables}/bin/nft -f
           flush ruleset
-          include "${cfg.rulesetFile}"
+          include "${checkedRulesetFile}"
         '';
         checkScript = pkgs.writeScript "nftables-check" ''
           #! ${pkgs.runtimeShell} -e
