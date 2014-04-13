From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nsd-service: fixed few bugs and incremented nsd's user id
Date: Sun, 13 Apr 2014 18:54:37 +0000
Message-ID: <2240.patch.fcf3d4435ddd@nixpkgs.nixlore.dev>
In-Reply-To: <2240@nixpkgs.nixlore.dev>
References: <2240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2240/commits/fcf3d4435ddd33e9d46586bc769f7342d652526f
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                |  4 +--
 nixos/modules/services/networking/nsd.nix | 35 ++++++++++++-----------
 2 files changed, 20 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 99ef1f0c54fd..270645d329c2 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -130,7 +130,7 @@
       newrelic = 119;
       starbound = 120;
       hydra     = 121;
-      nsd       = 122;
+      nsd       = 124;
 
       # When adding a uid, make sure it doesn't match an existing gid.
 
@@ -234,7 +234,7 @@
       newrelic = 119;
       starbound = 120;
       grsecurity = 121;
-      nsd = 122;
+      nsd = 124;
 
       # When adding a gid, make sure it doesn't match an existing uid.
 
diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
index 541bd56dd7f5..adfee1caec58 100644
--- a/nixos/modules/services/networking/nsd.nix
+++ b/nixos/modules/services/networking/nsd.nix
@@ -18,7 +18,7 @@ let
             cat > "$out/${zoneName}" <<_EOF_
             ${zoneOptions.data}
             _EOF_
-          '') cfg.zones))
+          '') zoneConfigs))
         ];
   };
 
@@ -55,7 +55,7 @@ let
       tcp-timeout:         ${toString cfg.tcpTimeout}
       ipv4-edns-size:      ${toString cfg.ipv4EDNSSize}
       ipv6-edns-size:      ${toString cfg.ipv6EDNSSize}
-      statistics:          ${toString cfg.statistics}
+      ${if cfg.statistics == null then "" else "statistics:          ${toString cfg.statistics}"}
       xfrd-reload-timeout: ${toString cfg.xfrdReloadTimeout}
       zonefiles-check:     ${yesOrNo  cfg.zonefilesCheck}
 
@@ -99,8 +99,8 @@ let
     secret=$(cat "${keyOptions.keyFile}")
     dest="${stateDir}/private/${keyName}"
     echo "  secret: \"$secret\"" > "$dest"
-    chown ${username}:${username} "$dest"
-    chmod 0400 "$dest"
+    ${pkgs.coreutils}/bin/chown ${username}:${username} "$dest"
+    ${pkgs.coreutils}/bin/chmod 0400 "$dest"
   '') cfg.keys);
 
 
@@ -422,10 +422,11 @@ in
       };
 
       statistics = mkOption {
-        type        = types.int;
-        default     = 3600;
+        type        = types.nullOr types.int;
+        default     = null;
         description = ''
           Statistics are produced every number of seconds. Prints to log.
+          If null no statistics are logged.
         '';
       };
 
@@ -726,21 +727,21 @@ in
       };
 
       preStart = ''
-        mkdir -m 0700 -p "${stateDir}/private"
-        mkdir -m 0700 -p "${stateDir}/tmp"
-        mkdir -m 0700 -p "${stateDir}/var"
+        ${pkgs.coreutils}/bin/mkdir -m 0700 -p "${stateDir}/private"
+        ${pkgs.coreutils}/bin/mkdir -m 0700 -p "${stateDir}/tmp"
+        ${pkgs.coreutils}/bin/mkdir -m 0700 -p "${stateDir}/var"
 
-        touch "${stateDir}/don't touch anything in here"
+        ${pkgs.coreutils}/bin/touch "${stateDir}/don't touch anything in here"
 
-        rm -f "${stateDir}/private/"*
-        rm -f "${stateDir}/tmp/"*
+        ${pkgs.coreutils}/bin/rm -f "${stateDir}/private/"*
+        ${pkgs.coreutils}/bin/rm -f "${stateDir}/tmp/"*
 
-        chown nsd:nsd -R "${stateDir}/private"
-        chown nsd:nsd -R "${stateDir}/tmp"
-        chown nsd:nsd -R "${stateDir}/var"
+        ${pkgs.coreutils}/bin/chown nsd:nsd -R "${stateDir}/private"
+        ${pkgs.coreutils}/bin/chown nsd:nsd -R "${stateDir}/tmp"
+        ${pkgs.coreutils}/bin/chown nsd:nsd -R "${stateDir}/var"
 
-        rm -f "${stateDir}/zones"
-        ln -s "${zoneFiles}" "${stateDir}/zones"
+        ${pkgs.coreutils}/bin/rm -rf "${stateDir}/zones"
+        ${pkgs.coreutils}/bin/cp -r  "${zoneFiles}" "${stateDir}/zones"
 
         ${copyKeys}
       '';
