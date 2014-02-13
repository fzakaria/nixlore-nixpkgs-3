From: "Thiago Tonelli Bartolomei" <thiagobart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adding wantedBy graphical.target
Date: Thu, 13 Feb 2014 16:15:59 +0000
Message-ID: <1739.patch.2dcf9338178b@nixpkgs.nixlore.dev>
In-Reply-To: <1739@nixpkgs.nixlore.dev>
References: <1739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1739/commits/2dcf9338178bc784c59034fecb32de3de32c1284
X-GitHub-Login: ttonelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/redshift.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
index 368403ed8a5a..332d742a1416 100644
--- a/nixos/modules/services/x11/redshift.nix
+++ b/nixos/modules/services/x11/redshift.nix
@@ -54,6 +54,7 @@ in {
       description = "Redshift colour temperature adjuster";
       requires = [ "display-manager.service" ];
       after = [ "display-manager.service" ];
+      wantedBy = [ "graphical.target" ];
       serviceConfig.ExecStart = ''
         ${pkgs.redshift}/bin/redshift \
           -l ${cfg.latitude}:${cfg.longitude} \
