From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] Some WIP adjustments
Date: Thu, 29 Aug 2019 00:44:27 +0000
Message-ID: <67664.patch.1e614d5fb35a@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664/commits/1e614d5fb35a88272839e066f124f6f227c5ae47
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/invidious.nix | 10 +++---
 .../compilers/crystal/build-package.nix       |  2 +-
 pkgs/servers/invidious/default.nix            | 34 +++++++++++++++++--
 3 files changed, 37 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 3c7a76f3e481..cb9f9370e77a 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -188,7 +188,7 @@ let
   nginxConfig = lib.mkIf cfg.nginx {
 
     services.invidious.settings = {
-      https_only = config.services.nginx.virtualHosts.${cfg.settings.domain}.forceSSL;
+      #https_only = config.services.nginx.virtualHosts.${cfg.settings.domain}.forceSSL;
 
       /*
       TODO: What does this do?
@@ -204,11 +204,9 @@ let
 
     services.nginx = {
       enable = true;
-      virtualHosts.${cfg.settings.domain} = {
-        locations."/".proxyPass = "http://localhost:${cfg.port}";
-        # TODO: Do we need to set root for this to work?
-        enableACME = lib.mkDefault true;
-        forceSSL = lib.mkDefault true;
+      virtualHosts.${cfg.settings.domain or null} = {
+        locations."/".proxyPass = "http://localhost:${toString cfg.port}";
+        forceSSL = lib.mkIf (cfg.settings.https_only or false) true;
       };
     };
 
diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
index 8ffa89a11b4a..a541a478b07b 100644
--- a/pkgs/development/compilers/crystal/build-package.nix
+++ b/pkgs/development/compilers/crystal/build-package.nix
@@ -14,7 +14,7 @@ let
     path = fetchFromGitHub value;
   }) (import shardsFile));
 
-  defaultOptions = [ "--release" "--progress" "--no-debug" "--verbose" ];
+  defaultOptions = [ "--release" "--progress" "--verbose" ];
 
 in stdenv.mkDerivation (mkDerivationArgs // {
 
diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
index 301add5bfc07..5efaf3818852 100644
--- a/pkgs/servers/invidious/default.nix
+++ b/pkgs/servers/invidious/default.nix
@@ -1,4 +1,4 @@
-{ lib, crystal, fetchgit, git, libxml2, sqlite, openssl_1_0_2, yaml2json }:
+{ lib, crystal, fetchgit, git, libxml2, sqlite, openssl_1_0_2, imagemagick7, writeText }:
 crystal.buildCrystalPackage rec {
   pname = "invidious";
   version = "0.19.1";
@@ -6,13 +6,39 @@ crystal.buildCrystalPackage rec {
   src = fetchgit {
     url = "https://github.com/omarroth/invidious.git";
     rev = version;
-    sha256 = "1z3s9qq6bzzgwjyijffy46cby2f8n03461a0ykpwsjhlyd9ls8bf";
+    sha256 = "1y062ngy0wi6aa4bnz68c6jniy6c6bmz6lcvh40gz7c85rwqm23g";
     # Needed for extracting commit history, as well as for git version embedding
     deepClone = true;
   };
 
   nativeBuildInputs = [ git ];
 
+  patches = [ (writeText "patch" ''
+    diff --git a/src/invidious.cr b/src/invidious.cr
+    index 315363d..d0cda68 100644
+    --- a/src/invidious.cr
+    +++ b/src/invidious.cr
+    @@ -5202,4 +5202,5 @@ add_context_storage_type(Preferences)
+     add_context_storage_type(User)
+
+     Kemal.config.logger = logger
+    +Kemal.config.port = config.external_port || 3000
+     Kemal.run
+    diff --git a/src/invidious/helpers/utils.cr b/src/invidious/helpers/utils.cr
+    index 69aae83..91e1c14 100644
+    --- a/src/invidious/helpers/utils.cr
+    +++ b/src/invidious/helpers/utils.cr
+    @@ -209,7 +209,7 @@ end
+
+     def make_host_url(config, kemal_config)
+       ssl = config.https_only || kemal_config.ssl
+    -  port = config.external_port || kemal_config.port
+    +  port = kemal_config.port
+
+       if ssl
+         scheme = "https://"
+  '') ];
+
   postPatch = ''
     # Patch the assets and locales paths to be absolute
     sed -i src/invidious.cr \
@@ -27,6 +53,10 @@ crystal.buildCrystalPackage rec {
     # https://github.com/omarroth/invidious/pull/729
     sed -i config/migrate-scripts/migrate-db-3646395.sh \
       -e 's|psql invidious <|psql invidious kemal <|g'
+
+    # Needed for captcha to work. Note that imagemagick7_light wouldn't work
+    substituteInPlace src/invidious/users.cr \
+      --replace 'Process.run(%(convert' 'Process.run(%(${imagemagick7}/bin/convert'
   '';
 
   shardsFile = ./shards.nix;
