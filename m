From: "derchris" <derchris@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bareos: some option cleanup
Date: Sun, 16 Oct 2016 21:59:46 +0000
Message-ID: <19607.patch.4b341acfa9de@nixpkgs.nixlore.dev>
In-Reply-To: <19607@nixpkgs.nixlore.dev>
References: <19607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19607/commits/4b341acfa9de2d56c3499159302e12bb3e1aded9
X-GitHub-Login: derchrisuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/bareos.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/backup/bareos.nix b/nixos/modules/services/backup/bareos.nix
index 4df56605ae9b..0f5acc7be630 100644
--- a/nixos/modules/services/backup/bareos.nix
+++ b/nixos/modules/services/backup/bareos.nix
@@ -32,7 +32,7 @@ let
         WorkingDirectory = "${libDir}"
         ${concatMapStrings ({ protocol, addr, ... }: ''
           FDAddresses = { ${protocol} = { addr = ${addr} }} '') fd_cfg.listen}
-        Compatible = ${fd_cfg.compatible}
+        Compatible = ${boolSwitch fd_cfg.compatible}
         ${optionalString fd_cfg.tls.enable ''
           TLS Enable = ${boolSwitch fd_cfg.tls.enable}
           TLS Require = ${boolSwitch fd_cfg.tls.require}
@@ -79,8 +79,7 @@ in {
         type = with types; listOf (submodule {
           options = {
             protocol = mkOption {
-              type = types.nullOr types.str;
-              default = null;
+              type = types.enum ["ipv4" "ipv6"];
               description = ''
                 IP type, IPv4 or IPv6.
               '';
@@ -97,7 +96,7 @@ in {
       };
 
       compatible = mkOption {
-         default = "yes";
+         default = true;
          description = ''
            Run Bareos in Compatibility mode.
          '';
