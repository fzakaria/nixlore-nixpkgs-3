From: "Robert Irelan" <rirelan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add script to move /var/subsonic to cfg.home
Date: Sun, 15 May 2016 01:38:47 +0000
Message-ID: <15471.patch.cf14dad167b1@nixpkgs.nixlore.dev>
In-Reply-To: <15471@nixpkgs.nixlore.dev>
References: <15471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15471/commits/cf14dad167b19314f1497fff6b28bcbd597a7f8e
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/subsonic.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/misc/subsonic.nix b/nixos/modules/services/misc/subsonic.nix
index a3c2d6c681d7..c2efd53d413a 100644
--- a/nixos/modules/services/misc/subsonic.nix
+++ b/nixos/modules/services/misc/subsonic.nix
@@ -123,6 +123,18 @@ let cfg = config.services.subsonic; in {
       '';
 
       preStart = ''
+        # Formerly this module set cfg.home to /var/subsonic. Try to move
+        # /var/subsonic to cfg.home.
+        oldHome="/var/subsonic"
+        if [ "${cfg.home}" != "$oldHome" ] &&
+                ! [ -e "${cfg.home}" ] &&
+                [ -d "$oldHome" ] &&
+                [ $(${pkgs.coreutils}/bin/stat -c %u "$oldHome") -eq \
+                    ${toString config.users.extraUsers.subsonic.uid} ]; then
+            logger Moving "$oldHome" to "${cfg.home}"
+            ${pkgs.coreutils}/bin/mv -T "$oldHome" "${cfg.home}"
+        fi
+
         # Install transcoders.
         ${pkgs.coreutils}/bin/rm -rf ${cfg.home}/transcode ; \
         ${pkgs.coreutils}/bin/mkdir -p ${cfg.home}/transcode ; \
