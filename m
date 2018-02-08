From: "Hamish Hutchings" <moredhel@aoeu.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] remove debug option
Date: Thu, 08 Feb 2018 20:28:28 +0000
Message-ID: <34749.patch.b473e86235b2@nixpkgs.nixlore.dev>
In-Reply-To: <34749@nixpkgs.nixlore.dev>
References: <34749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34749/commits/b473e86235b271f3bf4d0e375fe3d3bd8dcf6901
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/traefik.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 16fb421c993d..2742931bb3c8 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -85,7 +85,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         PermissionsStartOnly = true;
-        ExecStart = ''${cfg.package.bin}/bin/traefik --configfile=${configFile} -l debug'';
+        ExecStart = ''${cfg.package.bin}/bin/traefik --configfile=${configFile}'';
         ExecStartPre = [
           ''${pkgs.coreutils}/bin/mkdir -p "${cfg.dataDir}"''
           ''${pkgs.coreutils}/bin/chmod 700 "${cfg.dataDir}"''
