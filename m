From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nsd: check config and zone files before start
Date: Thu, 12 Nov 2015 18:51:24 +0000
Message-ID: <10991.patch.08efa846d767@nixpkgs.nixlore.dev>
In-Reply-To: <10991@nixpkgs.nixlore.dev>
References: <10991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10991/commits/08efa846d7674194d4507e1faa84ffadcfe5b686
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch NSD will use nsd-checkconf and nsd-checkzone in its
systemd ExecStartPre script. This makes sure that NSD won't start
if any errors are present. Further on failure it explicitly checks
if dollar signs are escaped which is not needed/allowed anymore since
pull #9284 and explains how to upgrade.
---
 nixos/modules/services/networking/nsd.nix | 27 ++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
index d556a283d6dd..045f6f390798 100644
--- a/nixos/modules/services/networking/nsd.nix
+++ b/nixos/modules/services/networking/nsd.nix
@@ -683,15 +683,15 @@ in
       };
 
       preStart = ''
+        ${pkgs.coreutils}/bin/rm -Rf "${stateDir}/private/"
+        ${pkgs.coreutils}/bin/rm -Rf "${stateDir}/tmp/"
+
         ${pkgs.coreutils}/bin/mkdir -m 0700 -p "${stateDir}/private"
         ${pkgs.coreutils}/bin/mkdir -m 0700 -p "${stateDir}/tmp"
         ${pkgs.coreutils}/bin/mkdir -m 0700 -p "${stateDir}/var"
 
         ${pkgs.coreutils}/bin/touch "${stateDir}/don't touch anything in here"
 
-        ${pkgs.coreutils}/bin/rm -f "${stateDir}/private/"*
-        ${pkgs.coreutils}/bin/rm -f "${stateDir}/tmp/"*
-
         ${pkgs.coreutils}/bin/chown nsd:nsd -R "${stateDir}/private"
         ${pkgs.coreutils}/bin/chown nsd:nsd -R "${stateDir}/tmp"
         ${pkgs.coreutils}/bin/chown nsd:nsd -R "${stateDir}/var"
@@ -700,6 +700,27 @@ in
         ${pkgs.coreutils}/bin/cp -r  "${zoneFiles}" "${stateDir}/zones"
 
         ${copyKeys}
+
+
+        echo  "checking zone files"
+        pushd "${stateDir}/zones" > /dev/null
+
+        for zoneFile in *; do
+          ${nsdPkg}/sbin/nsd-checkzone "$zoneFile" "$zoneFile" || {
+            if grep -q \\\\\\$ "$zoneFile"; then
+              echo zone "$zoneFile" contains escaped dollar signes \\\$
+              echo Escaping them is not needed any more. Please make shure \
+                   to unescape them where they prefix a variable name
+            fi
+
+            exit 1
+          }
+        done
+
+        popd > /dev/null
+
+        echo "checking configuration files"
+        ${nsdPkg}/sbin/nsd-checkconf ${configFile}
       '';
     };
 
