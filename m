From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] Remove cgminer
Date: Mon, 07 Apr 2014 14:14:20 +0000
Message-ID: <2160.patch.d04c4762463a@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160/commits/d04c4762463acb7c0b832c06f624e39fc0c312b3
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends on a package removed due to requireFile
---
 nixos/modules/misc/ids.nix                 |   1 -
 nixos/modules/module-list.nix              |   1 -
 nixos/modules/services/misc/cgminer.nix    | 144 ---------------------
 pkgs/applications/misc/cgminer/default.nix |  48 -------
 pkgs/top-level/all-packages.nix            |   4 -
 5 files changed, 198 deletions(-)
 delete mode 100644 nixos/modules/services/misc/cgminer.nix
 delete mode 100644 pkgs/applications/misc/cgminer/default.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index b7912b6630e5..4bf914752102 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -109,7 +109,6 @@
       mongodb = 98;
       openldap = 99;
       memcached = 100;
-      cgminer = 101;
       munin = 102;
       logcheck = 103;
       nix-ssh = 104;
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 86bb87e91dec..94f7b70b4447 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -123,7 +123,6 @@
   ./services/mail/postfix.nix
   ./services/mail/spamassassin.nix
   ./services/misc/autofs.nix
-  ./services/misc/cgminer.nix
   ./services/misc/dictd.nix
   ./services/misc/disnix.nix
   ./services/misc/felix.nix
diff --git a/nixos/modules/services/misc/cgminer.nix b/nixos/modules/services/misc/cgminer.nix
deleted file mode 100644
index 20b7c34e886e..000000000000
--- a/nixos/modules/services/misc/cgminer.nix
+++ /dev/null
@@ -1,144 +0,0 @@
-{ config, pkgs, ... }:
-
-with pkgs.lib;
-
-let
-  cfg = config.services.cgminer;
-
-  convType = with builtins;
-    v: if isBool v then (if v then "true" else "false") else toString v;
-  mergedHwConfig =
-    mapAttrsToList (n: v: ''"${n}": "${(concatStringsSep "," (map convType v))}"'')
-      (foldAttrs (n: a: [n] ++ a) [] cfg.hardware);
-  mergedConfig = with builtins;
-    mapAttrsToList (n: v: ''"${n}":  ${if isBool v then "" else ''"''}${convType v}${if isBool v then "" else ''"''}'')
-      cfg.config;
-
-  cgminerConfig = pkgs.writeText "cgminer.conf" ''
-  {
-  ${concatStringsSep ",\n" mergedHwConfig},
-  ${concatStringsSep ",\n" mergedConfig},
-  "pools": [
-  ${concatStringsSep ",\n"
-    (map (v: ''{"url": "${v.url}", "user": "${v.user}", "pass": "${v.pass}"}'')
-          cfg.pools)}]
-  }
-  '';
-in
-{
-  ###### interface
-  options = {
-
-    services.cgminer = {
-
-      enable = mkOption {
-        default = false;
-        description = ''
-          Whether to enable cgminer, an ASIC/FPGA/GPU miner for bitcoin and
-          litecoin.
-        '';
-      };
-
-      package = mkOption {
-        default = pkgs.cgminer;
-        description = "Which cgminer derivation to use.";
-        type = types.package;
-      };
-
-      user = mkOption {
-        default = "cgminer";
-        description = "User account under which cgminer runs";
-      };
-
-      pools = mkOption {
-        default = [];  # Run benchmark
-        description = "List of pools where to mine";
-        example = [{
-          url = "http://p2pool.org:9332";
-          username = "17EUZxTvs9uRmPsjPZSYUU3zCz9iwstudk";
-          password="X";
-        }];
-      };
-
-      hardware = mkOption {
-        default = []; # Run without options
-        description= "List of config options for every GPU";
-        example = [
-        {
-          intensity = 9;
-          gpu-engine = "0-985";
-          gpu-fan = "0-85";
-          gpu-memclock = 860;
-          gpu-powertune = 20;
-          temp-cutoff = 95;
-          temp-overheat = 85;
-          temp-target = 75;
-        }
-        {
-          intensity = 9;
-          gpu-engine = "0-950";
-          gpu-fan = "0-85";
-          gpu-memclock = 825;
-          gpu-powertune = 20;
-          temp-cutoff = 95;
-          temp-overheat = 85;
-          temp-target = 75;
-        }];
-      };
-
-      config = mkOption {
-        default = {};
-        description = "Additional config";
-        example = {
-          auto-fan = true;
-          auto-gpu = true;
-          expiry = 120;
-          failover-only = true;
-          gpu-threads = 2;
-          log = 5;
-          queue = 1;
-          scan-time = 60;
-          temp-histeresys = 3;
-        };
-      };
-    };
-  };
-
-
-  ###### implementation
-
-  config = mkIf config.services.cgminer.enable {
-
-    users.extraUsers = optionalAttrs (cfg.user == "cgminer") (singleton
-      { name = "cgminer";
-        uid = config.ids.uids.cgminer;
-        description = "Cgminer user";
-      });
-
-    environment.systemPackages = [ cfg.package ];
-
-    systemd.services.cgminer = {
-      path = [ pkgs.cgminer ];
-
-      after = [ "network.target" "display-manager.service" ];
-      wantedBy = [ "multi-user.target" ];
-
-      environment = {
-        LD_LIBRARY_PATH = ''/run/opengl-driver/lib:/run/opengl-driver-32/lib'';
-        DISPLAY = ":0";
-        GPU_MAX_ALLOC_PERCENT = "100";
-        GPU_USE_SYNC_OBJECTS = "1";
-      };
-
-      serviceConfig = {
-        ExecStart = "${pkgs.cgminer}/bin/cgminer --syslog --text-only --config ${cgminerConfig}";
-        User = cfg.user;
-        RestartSec = "30s";
-        Restart = "always";
-        StartLimitInterval = "1m";
-      };
-    };
-
-  };
-
-}
diff --git a/pkgs/applications/misc/cgminer/default.nix b/pkgs/applications/misc/cgminer/default.nix
deleted file mode 100644
index 3247cb609fa6..000000000000
--- a/pkgs/applications/misc/cgminer/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ fetchgit, stdenv, pkgconfig, libtool, autoconf, automake
-, curl, ncurses, amdappsdk, amdadlsdk, xorg, jansson }:
-
-stdenv.mkDerivation rec {
-  version = "3.7.2";
-  name = "cgminer-${version}";
-
-  src = fetchgit {
-    url = "https://github.com/ckolivas/cgminer.git";
-    rev = "refs/tags/v3.7.2";
-    sha256  = "0hl71328l19rlclajb6k9xsqybm2ln8g44p788gijpw4laj9yli6";
-  };
-
-  buildInputs = [
-    autoconf automake pkgconfig libtool curl ncurses amdappsdk amdadlsdk
-    xorg.libX11 xorg.libXext xorg.libXinerama jansson
-  ];
-  configureScript = "./autogen.sh";
-  configureFlags = "--enable-scrypt --enable-opencl";
-  NIX_LDFLAGS = "-lgcc_s -lX11 -lXext -lXinerama";
-
-  preConfigure = ''
-    ln -s ${amdadlsdk}/include/* ADL_SDK/
-  '';
-
-  postBuild = ''
-    gcc api-example.c -o cgminer-api
-  '';
-
-  postInstall = ''
-    cp cgminer-api $out/bin/
-    chmod 444 $out/bin/*.cl
-  '';
-
-  meta = with stdenv.lib; {
-    description = "CPU/GPU miner in c for bitcoin";
-    longDescription= ''
-      This is a multi-threaded multi-pool GPU, FPGA and ASIC miner with ATI GPU
-      monitoring, (over)clocking and fanspeed support for bitcoin and derivative
-      coins. Do not use on multiple block chains at the same time!
-    '';
-    homepage = "https://github.com/ckolivas/cgminer";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.offline ];
-    platforms = stdenv.lib.platforms.linux;
-    hydraPlatforms = [];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fff1e1ea86f5..a442732c35d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7725,10 +7725,6 @@ let
 
   cgit = callPackage ../applications/version-management/git-and-tools/cgit { };
 
-  cgminer = callPackage ../applications/misc/cgminer {
-    amdappsdk = amdappsdk28;
-  };
-
   chatzilla = callPackage ../applications/networking/irc/chatzilla {
     xulrunner = firefox36Pkgs.xulrunner;
   };
