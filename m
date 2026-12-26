From: "SaltedFishes" <main@saltedfishes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2raya: 2.2.7.5 -> 2.5.18
Date: Sat, 26 Dec 2026 08:47:45 +0000
Message-ID: <607552.patch.54f1ee0f32c0@nixpkgs.nixlore.dev>
In-Reply-To: <607552@nixpkgs.nixlore.dev>
References: <607552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607552/commits/54f1ee0f32c01ba482ecee7efcaa3f32395de7e7
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  6 ++++
 nixos/modules/services/networking/v2raya.nix | 14 ++++----
 pkgs/by-name/v2/v2raya/package.nix           | 36 +++++++++++++++-----
 3 files changed, 42 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 840f6657fa18..ff73bc205e56 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26819,6 +26819,12 @@
     githubId = 78461130;
     keys = [ { fingerprint = "CA52 EE7B E681 720E 32B6  6792 FE52 FD65 B76E 4751"; } ];
   };
+  saltedfishes = {
+    name = "SaltedFishes";
+    email = "main@saltedfishes.com";
+    github = "SaltedFishesNG";
+    githubId = 181848079;
+  };
   samalws = {
     email = "sam@samalws.com";
     name = "Sam Alws";
diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
index acc0a38b049f..9ffebdabef4d 100644
--- a/nixos/modules/services/networking/v2raya.nix
+++ b/nixos/modules/services/networking/v2raya.nix
@@ -12,20 +12,22 @@ let
 in
 
 {
+  imports = [
+    (mkRemovedOptionModule [ "services" "v2raya" "cliPackage" ] ''
+      v2rayA now exclusively uses its bundled v2raya_core binary.
+    '')
+  ];
+
   options = {
     services.v2raya = {
       enable = options.mkEnableOption "the v2rayA service";
 
       package = options.mkPackageOption pkgs "v2raya" { };
-      cliPackage = options.mkPackageOption pkgs "v2ray" {
-        example = "pkgs.xray";
-        extraDescription = "This is the package used for overriding the value of the `v2ray` attribute in the package set by `services.v2raya.package`.";
-      };
     };
   };
 
   config = mkIf config.services.v2raya.enable {
-    environment.systemPackages = [ (cfg.package.override { v2ray = cfg.cliPackage; }) ];
+    environment.systemPackages = [ cfg.package ];
 
     systemd.services.v2raya =
       let
@@ -50,7 +52,7 @@ in
 
         serviceConfig = {
           User = "root";
-          ExecStart = "${getExe (cfg.package.override { v2ray = cfg.cliPackage; })} --log-disable-timestamp";
+          ExecStart = "${getExe cfg.package} --log-disable-timestamp";
           Environment = [ "V2RAYA_LOG_FILE=/var/log/v2raya/v2raya.log" ];
           LimitNPROC = 500;
           LimitNOFILE = 1000000;
diff --git a/pkgs/by-name/v2/v2raya/package.nix b/pkgs/by-name/v2/v2raya/package.nix
index facfd2dff1c1..c1e917d2820d 100644
--- a/pkgs/by-name/v2/v2raya/package.nix
+++ b/pkgs/by-name/v2/v2raya/package.nix
@@ -11,20 +11,19 @@
   nodejs,
 
   makeWrapper,
-  v2ray,
   v2ray-geoip,
   v2ray-domain-list-community,
   nix-update-script,
 }:
 let
   pname = "v2raya";
-  version = "2.2.7.5";
+  version = "2.5.18";
 
   src = fetchFromGitHub {
     owner = "v2rayA";
     repo = "v2rayA";
     tag = "v${version}";
-    hash = "sha256-aa/Eb+fZQ1hwm6H7wb7mr0b4tCu12Mhy14OXNjZUJ0Y=";
+    hash = "sha256-3YRyIh4k1WFBH/VD3O8Naa+DekoWbtKd+CObqfbjPdQ=";
     postFetch = "sed -i -e 's/npmmirror/yarnpkg/g' $out/gui/yarn.lock";
   };
 
@@ -35,7 +34,7 @@ let
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/gui/yarn.lock";
-      hash = "sha256-g+hI9n+nfXAcuEpjvDDaHg/DfjtNusOaw3S6kC1QDn4=";
+      hash = "sha256-vxvvB4xvOiACX3kgY8DEVtnNo3CNoLOtpoouPFTCZ68=";
     };
 
     env.OUTPUT_DIR = placeholder "out";
@@ -55,13 +54,29 @@ let
     ];
   };
 
+  core = buildGoModule {
+    pname = "v2raya-core";
+    inherit version src;
+
+    sourceRoot = "${src.name}/core";
+    vendorHash = "sha256-+qPqtsLScL0UafNnwQK2+bS5g+4KzkabU/Q0kOCpnU8=";
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.Version=${version}"
+    ];
+    subPackages = [ "./main" ];
+    postInstall = "mv $out/bin/main $out/bin/v2raya_core";
+  };
+
 in
 buildGoModule {
   inherit pname version src;
 
   sourceRoot = "${src.name}/service";
 
-  vendorHash = "sha256-uiURsB1V4IB77YKLu5gdaqw9Fuja6fC5adWYDE3OE+Q=";
+  vendorHash = "sha256-PE36aAmvazZVsFCmkYfEQe05/pWiE4CiEgtVnVBqqEs=";
 
   ldflags = [
     "-s"
@@ -84,14 +99,16 @@ buildGoModule {
       --replace-fail 'Icon=/usr/share/icons/hicolor/512x512/apps/v2raya.png' 'Icon=v2raya'
 
     wrapProgram $out/bin/v2rayA \
-      --prefix PATH ":" "${lib.makeBinPath [ v2ray ]}" \
+      --prefix PATH ":" "${lib.makeBinPath [ core ]}" \
       --prefix XDG_DATA_DIRS ":" ${assetsDir}/share
   '';
 
   passthru = {
-    inherit web;
+    inherit core web;
     updateScript = nix-update-script {
       extraArgs = [
+        "--subpackage"
+        "core"
         "--subpackage"
         "web"
       ];
@@ -104,6 +121,9 @@ buildGoModule {
     mainProgram = "v2rayA";
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ChaosAttractor ];
+    maintainers = with lib.maintainers; [
+      ChaosAttractor
+      saltedfishes
+    ];
   };
 }
