From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] apcupsd: make systemd create /run directory for us
Date: Thu, 24 May 2018 10:05:24 +0000
Message-ID: <41017.patch.7736ce462bec@nixpkgs.nixlore.dev>
In-Reply-To: <41017@nixpkgs.nixlore.dev>
References: <41017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41017/commits/7736ce462bec1f8f512bb4169977fa9ee2618362
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/apcupsd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/apcupsd.nix b/nixos/modules/services/monitoring/apcupsd.nix
index 839116de6265..fbccdf3b67b2 100644
--- a/nixos/modules/services/monitoring/apcupsd.nix
+++ b/nixos/modules/services/monitoring/apcupsd.nix
@@ -150,8 +150,8 @@ in
     systemd.services.apcupsd = {
       description = "APC UPS Daemon";
       wantedBy = [ "multi-user.target" ];
-      preStart = "mkdir -p /run/apcupsd/";
       serviceConfig = {
+        RuntimeDirectory = "apcupsd";
         ExecStart = "${pkgs.apcupsd}/bin/apcupsd -b -f ${configFile} -d1";
         # TODO: When apcupsd has initiated a shutdown, systemd always ends up
         # waiting for it to stop ("A stop job is running for UPS daemon"). This
