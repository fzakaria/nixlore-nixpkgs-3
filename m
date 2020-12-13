From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Sun, 13 Dec 2020 18:17:40 +0000
Message-ID: <73223.c744047061@nixpkgs.nixlore.dev>
In-Reply-To: <73223@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#issuecomment-744047061
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see such problems with this patch:
```
diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 4d302299f5f..1aa3fc568d0 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -5,8 +5,6 @@ with lib;
 let
   cfg = config.services.phpfpm;

-  runtimeDir = "/run/phpfpm";
-
   toStr = value:
     if true == value then "yes"
     else if false == value then "no"
@@ -39,20 +37,11 @@ let
       options = {
         socket = mkOption {
           type = types.str;
+          default = "/run/phpfpm-${name}/${name}.sock";
           readOnly = true;
           description = ''
             Path to the unix socket file on which to accept FastCGI requests.
-            <note><para>This option is read-only and managed by NixOS.</para></note>
-          '';
-          example = "${runtimeDir}/<name>.sock";
-        };
-
-        listen = mkOption {
-          type = types.str;
-          default = "";
-          example = "/path/to/unix/socket";
-          description = ''
-            The address on which to accept FastCGI requests.
+            This option is read-only and reflects the value of "opt-services.phpfpm.pools._name_.listen" if a socket path is specified, and otherwise blank.
           '';
         };

@@ -91,11 +80,13 @@ let
         user = mkOption {
           type = types.str;
           description = "User account under which this pool runs.";
+          example = literalExample "config.services.nginx.user";
         };

         group = mkOption {
           type = types.str;
           description = "Group account under which this pool runs.";
+          example = literalExample "config.services.nginx.group";
         };

         settings = mkOption {
@@ -131,14 +122,14 @@ let
       };

       config = {
-        socket = if poolOpts.listen == "" then "${runtimeDir}/${name}.sock" else poolOpts.listen;
         group = mkDefault poolOpts.user;
         phpOptions = mkBefore cfg.phpOptions;

-        settings = mapAttrs (name: mkDefault){
-          listen = poolOpts.socket;
-          user = poolOpts.user;
-          group = poolOpts.group;
+        settings = mapAttrs (name: mkDefault) {
+          "listen" = poolOpts.socket;
+          "listen.owner" = poolOpts.user;
+          "listen.group" = poolOpts.group;
+          "listen.mode" = "0660";
         };
       };
     };
@@ -154,6 +145,11 @@ in {
       settings = mkOption {
         type = with types; attrsOf (oneOf [ str int bool ]);
         default = {};
+        example = literalExample ''
+          {
+            "log_level" = "debug";
+          }
+        '';
         description = ''
           PHP-FPM global directives. Refer to the "List of global php-fpm.conf directives" section of
           <link xlink:href="https://www.php.net/manual/en/install.fpm.configuration.php"/>
@@ -201,21 +197,51 @@ in {
         type = types.attrsOf (types.submodule poolOpts);
         default = {};
         example = literalExample ''
-         {
-           mypool = {
-             user = "php";
-             group = "php";
-             phpPackage = pkgs.php;
-             settings = {
-               "pm" = "dynamic";
-               "pm.max_children" = 75;
-               "pm.start_servers" = 10;
-               "pm.min_spare_servers" = 5;
-               "pm.max_spare_servers" = 20;
-               "pm.max_requests" = 500;
-             };
-           }
-         }'';
+          {
+            web1 = {
+              user = "nginx";
+              group = "nginx";
+              phpPackage = pkgs.php74;
+              settings = {
+                "pm" = "dynamic";
+                "pm.max_children" = 75;
+                "pm.start_servers" = 10;
+                "pm.min_spare_servers" = 5;
+                "pm.max_spare_servers" = 20;
+                "pm.max_requests" = 500;
+              };
+            }
+
+            web2 = {
+              user = "wwwrun";
+              group = "wwwrun";
+              phpPackage = pkgs.php80;
+              settings = {
+                "pm" = "dynamic";
+                "pm.max_children" = 75;
+                "pm.start_servers" = 10;
+                "pm.min_spare_servers" = 5;
+                "pm.max_spare_servers" = 20;
+                "pm.max_requests" = 500;
+              };
+            }
+
+            web3 = {
+              user = "php";
+              group = "php";
+              settings = {
+                "listen" = "9000";
+                "listen.allowed_clients" = "127.0.0.1, 129.0.0.223, 129.0.0.48";
+                "pm" = "dynamic";
+                "pm.max_children" = 75;
+                "pm.start_servers" = 10;
+                "pm.min_spare_servers" = 5;
+                "pm.max_spare_servers" = 20;
+                "pm.max_requests" = 500;
+              };
+            };
+          }
+        '';
         description = ''
           PHP-FPM pools. If no pools are defined, the PHP-FPM
           service is disabled.
@@ -227,9 +253,6 @@ in {
   config = mkIf (cfg.pools != {}) {

     warnings =
-      mapAttrsToList (pool: poolOpts: ''
-        Using config.services.phpfpm.pools.${pool}.listen is deprecated and will become unsupported in a future release. Please reference the read-only option config.services.phpfpm.pools.${pool}.socket to access the path of your socket.
-      '') (filterAttrs (pool: poolOpts: poolOpts.listen != "") cfg.pools) ++
       mapAttrsToList (pool: poolOpts: ''
         Using config.services.phpfpm.pools.${pool}.extraConfig is deprecated and will become unsupported in a future release. Please migrate your configuration to config.services.phpfpm.pools.${pool}.settings.
       '') (filterAttrs (pool: poolOpts: poolOpts.extraConfig != null) cfg.pools) ++
@@ -253,15 +276,19 @@ in {
     };

     systemd.services = mapAttrs' (pool: poolOpts:
+      let
+        cfgFile = fpmCfgFile pool poolOpts;
+        iniFile = phpIni poolOpts;
+        createSocket = poolOpts.socket == poolOpts.settings.listen;
+      in
+
       nameValuePair "phpfpm-${pool}" {
         description = "PHP FastCGI Process Manager service for pool ${pool}";
         after = [ "network.target" ];
         wantedBy = [ "phpfpm.target" ];
         partOf = [ "phpfpm.target" ];
-        serviceConfig = let
-          cfgFile = fpmCfgFile pool poolOpts;
-          iniFile = phpIni poolOpts;
-        in {
+
+        serviceConfig = {
           Slice = "phpfpm.slice";
           PrivateDevices = true;
           PrivateTmp = true;
@@ -272,9 +299,13 @@ in {
           Type = "notify";
           ExecStart = "${poolOpts.phpPackage}/bin/php-fpm -y ${cfgFile} -c ${iniFile}";
           ExecReload = "${pkgs.coreutils}/bin/kill -USR2 $MAINPID";
-          RuntimeDirectory = "phpfpm";
-          RuntimeDirectoryPreserve = true; # Relevant when multiple processes are running
           Restart = "always";
+          # User and group
+          User = poolOpts.user;
+          Group = poolOpts.group;
+          # Runtime directory and mode
+          RuntimeDirectory = "phpfpm-${pool}";
+          RuntimeDirectoryMode = "0750";
         };
       }
     ) cfg.pools;
```
Example configuration:
```
{ config, pkgs, ... }:
{
  users = {
    users.test-01 = { };
    users.test-02 = { };
    users.test-03 = { };
    groups.test-01 = { members = [ "test-01" ]; };
    groups.test-02 = { members = [ "test-02" ]; };
    groups.test-03 = { members = [ "test-03" ]; };
  };

  services.phpfpm = {
    settings = {
      "log_level" = "notice";
      "syslog.ident" = "php-fpm";
      "emergency_restart_threshold" = "10";
      "emergency_restart_interval" = "60";
      "process_control_timeout" = "10";
      "events.mechanism" = "epoll";
    };
    pools = {
      test-01 = {
        user = "test-01";
        group = "test-01";
        phpPackage = pkgs.php74;
        phpOptions = ''
          allow_url_fopen = On
          max_execution_time = 30
          max_input_time = 30
        '';
        settings = {
          # Pool Process Manager
          "pm" = "dynamic";
          "pm.max_children" = "20";
          "pm.start_servers" = "4";
          "pm.min_spare_servers" = "2";
          "pm.max_spare_servers" = "12";
          "pm.max_requests" = "400";
          # PM Status & ping
          "pm.status_path" = "/status";
          "ping.path" = "/ping";
          # Limits
          "rlimit_core" = "unlimited";
          "rlimit_files" = "131072";
        };
      };
      test-02 = {
        user = "test-02";
        group = "test-02";
        phpPackage = pkgs.php80;
        phpOptions = ''
          allow_url_fopen = On
          max_execution_time = 30
          max_input_time = 30
        '';
        settings = {
          # Pool Process Manager
          "pm" = "dynamic";
          "pm.max_children" = "20";
          "pm.start_servers" = "4";
          "pm.min_spare_servers" = "2";
          "pm.max_spare_servers" = "12";
          "pm.max_requests" = "400";
          # PM Status & ping
          "pm.status_path" = "/status";
          "ping.path" = "/ping";
          # Limits
          "rlimit_core" = "unlimited";
          "rlimit_files" = "131072";
        };
      };
      test-03 = {
        user = "test-03";
        group = "test-03";
        phpPackage = pkgs.php74;
        phpOptions = ''
          allow_url_fopen = On
          max_execution_time = 30
          max_input_time = 30
        '';
        settings = {
          # Listen on port
          "listen" = "9000";
          "listen.allowed_clients" = "127.0.0.1, 129.0.0.223, 129.0.0.48";
          # Pool Process Manager
          "pm" = "dynamic";
          "pm.max_children" = "20";
          "pm.start_servers" = "4";
          "pm.min_spare_servers" = "2";
          "pm.max_spare_servers" = "12";
          "pm.max_requests" = "400";
          # PM Status & ping
          "pm.status_path" = "/status";
          "ping.path" = "/ping";
          # Limits
          "rlimit_core" = "unlimited";
          "rlimit_files" = "131072";
        };
      };
    };
  };
}
```
Result:
```
ls -lah /run | grep phpfpm
drwxr-x---  2 test-01 test-01   60 дек 13 21:07 phpfpm-test-01
drwxr-x---  2 test-02 test-02   60 дек 13 21:07 phpfpm-test-02
drwxr-x---  2 test-03 test-03   40 дек 13 21:07 phpfpm-test-03
```
```
sudo ls -lah /run/phpfpm-test-01
итого 0
drwxr-x---  2 test-01 test-01  60 дек 13 21:07 .
drwxr-xr-x 26 root    root    740 дек 13 21:07 ..
srw-rw----  1 test-01 test-01   0 дек 13 21:07 test-01.sock

sudo ls -lah /run/phpfpm-test-02
итого 0
drwxr-x---  2 test-02 test-02  60 дек 13 21:07 .
drwxr-xr-x 26 root    root    740 дек 13 21:07 ..
srw-rw----  1 test-02 test-02   0 дек 13 21:07 test-02.sock

sudo ls -lah /run/phpfpm-test-03
итого 0
drwxr-x---  2 test-03 test-03  40 дек 13 21:07 .
drwxr-xr-x 26 root    root    740 дек 13 21:07 ..
```
```
sudo ss -lptun | grep php
tcp   LISTEN 0      0                  *:9000             *:*    users:((".php-fpm-wrappe",pid=51677,fd=9),(".php-fpm-wrappe",pid=51676,fd=9),(".php-fpm-wrappe",pid=51675,fd=9),(".php-fpm-wrappe",pid=51674,fd=9),(".php-fpm-wrappe",pid=51669,fd=6))
```
```
sudo ps -aux | grep php-fpm | sort -n
test-01   51664  0.0  1.1 441160 22460 ?        Ss   21:07   0:00 php-fpm: master process (/nix/store/hrcdm2slax4cf20sq1il1n8w00k4218v-phpfpm-test-01.conf)
test-01   51670  0.0  0.3 441160  7660 ?        S    21:07   0:00 php-fpm: pool test-01
test-01   51671  0.0  0.3 441160  7660 ?        S    21:07   0:00 php-fpm: pool test-01
test-01   51672  0.0  0.3 441160  7660 ?        S    21:07   0:00 php-fpm: pool test-01
test-01   51673  0.0  0.3 441160  7660 ?        S    21:07   0:00 php-fpm: pool test-01
test-02   51667  0.0  1.1 226120 22908 ?        Ss   21:07   0:00 php-fpm: master process (/nix/store/mnbrrg17ac6sx5in3x4m311f6bnp710h-phpfpm-test-02.conf)
test-02   51678  0.0  0.3 226120  8160 ?        S    21:07   0:00 php-fpm: pool test-02
test-02   51679  0.0  0.3 226120  8160 ?        S    21:07   0:00 php-fpm: pool test-02
test-02   51680  0.0  0.3 226120  8160 ?        S    21:07   0:00 php-fpm: pool test-02
test-02   51681  0.0  0.3 226120  8160 ?        S    21:07   0:00 php-fpm: pool test-02
test-03   51669  0.0  1.1 447092 22668 ?        Ss   21:07   0:00 php-fpm: master process (/nix/store/7zzwg870v29jfyrdpqv74klnzaljmp66-phpfpm-test-03.conf)
test-03   51674  0.0  0.3 447092  7696 ?        S    21:07   0:00 php-fpm: pool test-03
test-03   51675  0.0  0.3 447092  7696 ?        S    21:07   0:00 php-fpm: pool test-03
test-03   51676  0.0  0.3 447092  7696 ?        S    21:07   0:00 php-fpm: pool test-03
test-03   51677  0.0  0.3 447092  7696 ?        S    21:07   0:00 php-fpm: pool test-03

```
