From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] StevenBlack-hosts: Accepted @infinisil 's suggestions,fixing typos
Date: Fri, 14 Feb 2020 13:11:19 +0000
Message-ID: <80113.patch.8fe3eb3d15bd@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/8fe3eb3d15bd9222c86045beb20da4ee1b34bfef
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/StevenBlack-hosts.nix | 27 +++++++++----------
 .../networking/StevenBlack-hosts/default.nix  | 12 ++++++---
 2 files changed, 21 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
index 540b8bddac19..1deaad9d9a5e 100644
--- a/nixos/modules/services/networking/StevenBlack-hosts.nix
+++ b/nixos/modules/services/networking/StevenBlack-hosts.nix
@@ -1,21 +1,22 @@
 {config, lib, pkgs, ...}:
 with lib;
 {
-  options.services.stevenBlackHost = {
+  options.services.stevenBlackHosts = {
     enable = mkEnableOption "filtering hosts via StevenBlack's hosts file";
     flags = mkOption {
       description = ''
         Flags to passs while building the hosts file.
         Note that compress and skipstatichosts are passed by default.
         See also <link xlink:href="https://github.com/StevenBlack/hosts#command-line-options>here</link> for details.
-        Note that options thet modify directly the hosts file or he global DNS cache will error out as the hosts file is first built in the standard nix sandbox.
+        Note that options that modify directly the hosts file or he global DNS cache will error out
+        as the host file is first built in the standard nix sandbox.
       '';
       default = {};
       #TODO: cli setting type
       type = with types; attrsOf (
         oneOf [bool str (listOf bool) (listOf str)]
       );
-      
+
     };
     whitelist = mkOption {
       description = " List of hosts to allow";
@@ -24,21 +25,19 @@ with lib;
 
     };
   };
-  
+
   config =
     let
-      cfg = config.services.stevenBlackHost;
+      cfg = config.services.stevenBlackHosts;
     in mkIf cfg.enable {
-      
-      services.stevenBlackHost.flags={
+
+      services.stevenBlackHosts.flags={
         compress = mkDefault true;
         skipstatichosts = mkDefault true;
       };
-      
-      networking.extraHosts = 
-        builtins.readFile (pkgs.StevenBlack-hosts.override{
-          inherit (cfg) flags whitelist;
-        })
-      ;
+
+      networking.hostFiles = [( pkgs.StevenBlack-hosts.override {
+        inherit (cfg) flags whitelist;
+      })];
     };
-}
\ No newline at end of file
+}
diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
index f1de46f20946..149d4e995277 100644
--- a/pkgs/applications/networking/StevenBlack-hosts/default.nix
+++ b/pkgs/applications/networking/StevenBlack-hosts/default.nix
@@ -14,14 +14,14 @@ stdenvNoCC.mkDerivation rec {
   inherit whitelist;
   passAsFile = ["whitelist"];
   buildPhase =
-    let 
+    let
       py = python3.withPackages (ps: with ps;[
         lxml beautifulsoup4
       ]);
     in ''
       ln -s $whitelistPath whitelist
       ${py}/bin/python updateHostsFile.py \
-        ${lib.cli.toGNUCommandLineShell 
+        ${lib.cli.toGNUCommandLineShell
           {} (flags // {
             auto = true;
             noupdate = true;
@@ -29,14 +29,18 @@ stdenvNoCC.mkDerivation rec {
           })
         }
     '';
-  
+
   installPhase = ''
     cp hosts $out
   '';
-  
+
   meta = with lib;{
     homepage = "https://github.com/StevenBlack/hosts";
     description = "Extending and consolidating hosts files from several well-curated sources";
+    # While the python script may be MIT
+    # the various sources are under various licenses
+    # not all host sources are under free licenses,let alone permissive one
+    # https://github.com/StevenBlack/hosts#sources-of-hosts-data-unified-in-this-variant
     license = licenses.unfreeRedistributable;
     platforms = platforms.all;
   };
