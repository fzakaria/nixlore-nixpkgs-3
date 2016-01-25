From: "Slawomir Gonet" <slawek@otwiera.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sanoid: minor style-fixes
Date: Mon, 25 Jan 2016 15:59:38 +0000
Message-ID: <12609.patch.ba0abf0cb0c0@nixpkgs.nixlore.dev>
In-Reply-To: <12609@nixpkgs.nixlore.dev>
References: <12609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12609/commits/ba0abf0cb0c0aa349afcefea8504f94b7a823fc2
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indentation corrected, commented code deleted.
---
 nixos/modules/services/backup/sanoid.nix | 15 ++++++++-------
 pkgs/top-level/perl-packages.nix         |  5 ++---
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index 2d02278df23f..411436657848 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.services.sanoid;
-  
+
   makeConfigPart = name: cfg:
   ''
     [${name}]
@@ -53,7 +53,7 @@ in
                   Number of hourly snapshots to keep.
                 '';
               };
-              
+
               daily = mkOption {
                 type = types.nullOr types.int;
                 default = null;
@@ -61,7 +61,7 @@ in
                   Number of daily snapshots to keep.
                 '';
               };
-              
+
               monthly = mkOption {
                 type = types.nullOr types.int;
                 default = null;
@@ -69,7 +69,7 @@ in
                   Number of monthly snapshots to keep.
                 '';
               };
-              
+
               yearly = mkOption {
                 type = types.nullOr types.int;
                 default = null;
@@ -77,7 +77,7 @@ in
                   Number of yearly snapshots to keep.
                 '';
               };
-              
+
               autosnap = mkOption {
                 type = types.nullOr types.bool;
                 default = null;
@@ -85,7 +85,7 @@ in
                   Create snapshots automatically.
                 '';
               };
-              
+
               autoprune = mkOption {
                 type = types.nullOr types.bool;
                 default = null;
@@ -93,7 +93,8 @@ in
                   Prune old snapshots automatically.
                 '';
               };
-recursive = mkOption {
+
+              recursive = mkOption {
                 type = types.nullOr types.bool;
                 default = false;
                 description = ''
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 39135d193fae..6556ddb3780a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2031,14 +2031,13 @@ let self = _self // overrides; _self = with self; {
       maintainers = [ maintainers.rycee ];
     };
   };
-  
+
   ConfigIniFiles = buildPerlPackage rec {
     name = "Config-IniFiles-2.38";
     src = fetchurl {
       url = "mirror://cpan/authors/id/W/WA/WADG/${name}.tar.gz";
       sha256 = "0cz5gz5qk729nrbmamz84i3335cc3vfzz8z450crrvzip4isdpgc";
     };
-#    propagatedBuildInputs = [ MixinLinewise ];
     meta = {
       description = "A module for reading .ini-style configuration files.";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
@@ -10363,7 +10362,7 @@ let self = _self // overrides; _self = with self; {
       platforms = stdenv.lib.platforms.linux;
     };
   };
-  
+
   PackageVariant = buildPerlPackage {
     name = "Package-Variant-1.002002";
     src = fetchurl {
