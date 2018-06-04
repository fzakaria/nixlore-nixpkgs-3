From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] znc: add more bash quoting
Date: Mon, 04 Jun 2018 22:57:13 +0000
Message-ID: <41467.patch.9cc158b32a59@nixpkgs.nixlore.dev>
In-Reply-To: <41467@nixpkgs.nixlore.dev>
References: <41467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41467/commits/9cc158b32a59440933da0c8f0d394ba78c0e3f55
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/znc/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
index c09640e72d82..ceab0d8583ad 100644
--- a/nixos/modules/services/networking/znc/default.nix
+++ b/nixos/modules/services/networking/znc/default.nix
@@ -259,19 +259,19 @@ in
         # Ensure essential files exist.
         if [[ ! -f "$filepath" ]]; then
             echo "No znc.conf file found in ${cfg.dataDir}. Creating one now."
-            cp --no-clobber ${cfg.configFile} "$filepath"
+            cp --no-clobber "${cfg.configFile}" "$filepath"
             chmod u+rw "$filepath"
             chown ${cfg.user} "$filepath"
         fi
 
-        if [[ ! -f ${cfg.dataDir}/znc.pem ]]; then
+        if [[ ! -f "${cfg.dataDir}/znc.pem" ]]; then
           echo "No znc.pem file found in ${cfg.dataDir}. Creating one now."
-          ${pkgs.znc}/bin/znc --makepem --datadir ${cfg.dataDir}
+          ${pkgs.znc}/bin/znc --makepem --datadir "${cfg.dataDir}"
         fi
 
         # Symlink modules
-        rm ${cfg.dataDir}/modules || true
-        ln -fs ${modules}/lib/znc ${cfg.dataDir}/modules
+        rm "${cfg.dataDir}/modules" || true
+        ln -fs "${modules}/lib/znc" "${cfg.dataDir}/modules"
       '';
     };
 
