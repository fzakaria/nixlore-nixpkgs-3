From: "Pouya Abbassi" <abbassi.pouya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] v2raya: 2.2.7.5 -> 2.5.16
Date: Thu, 26 Nov 2026 01:30:24 +0000
Message-ID: <593383.patch.52d72be04608@nixpkgs.nixlore.dev>
In-Reply-To: <593383@nixpkgs.nixlore.dev>
References: <593383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593383/commits/52d72be04608eb814d178b42f2839e14a1cd19aa
X-GitHub-Login: pouya-abbassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/v2raya.nix | 24 ++++---
 pkgs/by-name/v2/v2raya/package.nix           | 68 +++++++++++++-------
 2 files changed, 55 insertions(+), 37 deletions(-)

diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
index acc0a38b049f..dd3a238fcc0b 100644
--- a/nixos/modules/services/networking/v2raya.nix
+++ b/nixos/modules/services/networking/v2raya.nix
@@ -12,20 +12,14 @@ let
 in
 
 {
-  options = {
-    services.v2raya = {
-      enable = options.mkEnableOption "the v2rayA service";
+  options.services.v2raya = {
+    enable = options.mkEnableOption "the v2rayA service";
 
-      package = options.mkPackageOption pkgs "v2raya" { };
-      cliPackage = options.mkPackageOption pkgs "v2ray" {
-        example = "pkgs.xray";
-        extraDescription = "This is the package used for overriding the value of the `v2ray` attribute in the package set by `services.v2raya.package`.";
-      };
-    };
+    package = options.mkPackageOption pkgs "v2raya" { };
   };
 
   config = mkIf config.services.v2raya.enable {
-    environment.systemPackages = [ (cfg.package.override { v2ray = cfg.cliPackage; }) ];
+    environment.systemPackages = [ cfg.package ];
 
     systemd.services.v2raya =
       let
@@ -39,7 +33,7 @@ in
       {
         unitConfig = {
           Description = "v2rayA service";
-          Documentation = "https://github.com/v2rayA/v2rayA/wiki";
+          Documentation = "https://github.com/v2rayA/v2rayA";
           After = [
             "network.target"
             "nss-lookup.target"
@@ -50,7 +44,7 @@ in
 
         serviceConfig = {
           User = "root";
-          ExecStart = "${getExe (cfg.package.override { v2ray = cfg.cliPackage; })} --log-disable-timestamp";
+          ExecStart = "${lib.getExe cfg.package} --log-disable-timestamp";
           Environment = [ "V2RAYA_LOG_FILE=/var/log/v2raya/v2raya.log" ];
           LimitNPROC = 500;
           LimitNOFILE = 1000000;
@@ -66,8 +60,12 @@ in
             bash
             iproute2
           ]
-          ++ lib.optionals nftablesEnabled [ nftables ]; # required by v2rayA TProxy functionality
+          ++ lib.optionals nftablesEnabled [ nftables ];
       };
+
+    systemd.tmpfiles.rules = [
+      "d /var/log/v2raya 0755 root root -"
+    ];
   };
 
   meta.maintainers = with maintainers; [ elliot ];
diff --git a/pkgs/by-name/v2/v2raya/package.nix b/pkgs/by-name/v2/v2raya/package.nix
index facfd2dff1c1..178fc1662975 100644
--- a/pkgs/by-name/v2/v2raya/package.nix
+++ b/pkgs/by-name/v2/v2raya/package.nix
@@ -4,28 +4,46 @@
   buildGoModule,
   fetchFromGitHub,
   fetchYarnDeps,
-  symlinkJoin,
-
   yarnConfigHook,
   yarnBuildHook,
   nodejs,
-
   makeWrapper,
-  v2ray,
   v2ray-geoip,
   v2ray-domain-list-community,
   nix-update-script,
 }:
 let
   pname = "v2raya";
-  version = "2.2.7.5";
+  version = "2.5.16";
 
   src = fetchFromGitHub {
     owner = "v2rayA";
     repo = "v2rayA";
     tag = "v${version}";
-    hash = "sha256-aa/Eb+fZQ1hwm6H7wb7mr0b4tCu12Mhy14OXNjZUJ0Y=";
-    postFetch = "sed -i -e 's/npmmirror/yarnpkg/g' $out/gui/yarn.lock";
+    hash = "sha256-+nqGhb3cOH/gwdRl41FQ6nsYTiS4uia960MKDox3QaQ=";
+  };
+
+  core = buildGoModule {
+    pname = "${pname}-core";
+    inherit version src;
+
+    sourceRoot = "${src.name}/core";
+
+    vendorHash = "sha256-0jMl0unNB5Atau+yKO7n4bR/Y1qzOKSG16S0Cu4lDz8=";
+
+    subPackages = [ "./main" ];
+
+    env.CGO_ENABLED = "0";
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.Version=${version}"
+    ];
+
+    postInstall = ''
+      mv $out/bin/main $out/bin/v2raya_core
+    '';
   };
 
   web = stdenv.mkDerivation {
@@ -35,7 +53,8 @@ let
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/gui/yarn.lock";
-      hash = "sha256-g+hI9n+nfXAcuEpjvDDaHg/DfjtNusOaw3S6kC1QDn4=";
+      mirrorUrl = "https://registry.npmjs.org/";
+      hash = "sha256-7HAmziWqrJ3uASgN/CCMdBHxBAOk6O30z3KJ3QCNMM8=";
     };
 
     env.OUTPUT_DIR = placeholder "out";
@@ -46,22 +65,13 @@ let
       nodejs
     ];
   };
-
-  assetsDir = symlinkJoin {
-    name = "assets";
-    paths = [
-      v2ray-geoip
-      v2ray-domain-list-community
-    ];
-  };
-
 in
 buildGoModule {
   inherit pname version src;
 
   sourceRoot = "${src.name}/service";
 
-  vendorHash = "sha256-uiURsB1V4IB77YKLu5gdaqw9Fuja6fC5adWYDE3OE+Q=";
+  vendorHash = "sha256-PE36aAmvazZVsFCmkYfEQe05/pWiE4CiEgtVnVBqqEs=";
 
   ldflags = [
     "-s"
@@ -78,20 +88,30 @@ buildGoModule {
   '';
 
   postInstall = ''
+    mv $out/bin/v2rayA $out/bin/v2raya
+    install -Dm755 ${core}/bin/v2raya_core $out/bin/v2raya_core
+
+    mkdir -p $out/share/v2raya
+    ln -s ${v2ray-geoip}/share/v2ray/geoip.dat \
+      $out/share/v2raya/geoip.dat
+    ln -s ${v2ray-domain-list-community}/share/v2ray/geosite.dat \
+      $out/share/v2raya/geosite.dat
+
+    wrapProgram $out/bin/v2raya \
+      --set V2RAYA_V2RAY_ASSETSDIR "$out/share/v2raya"
+
     install -Dm 444 ../install/universal/v2raya.desktop -t $out/share/applications
     install -Dm 444 ../install/universal/v2raya.png -t $out/share/icons/hicolor/512x512/apps
     substituteInPlace $out/share/applications/v2raya.desktop \
       --replace-fail 'Icon=/usr/share/icons/hicolor/512x512/apps/v2raya.png' 'Icon=v2raya'
-
-    wrapProgram $out/bin/v2rayA \
-      --prefix PATH ":" "${lib.makeBinPath [ v2ray ]}" \
-      --prefix XDG_DATA_DIRS ":" ${assetsDir}/share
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
@@ -101,7 +121,7 @@ buildGoModule {
   meta = {
     description = "Linux web GUI client of Project V which supports V2Ray, Xray, SS, SSR, Trojan and Pingtunnel";
     homepage = "https://github.com/v2rayA/v2rayA";
-    mainProgram = "v2rayA";
+    mainProgram = "v2raya";
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ChaosAttractor ];
