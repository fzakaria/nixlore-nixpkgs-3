From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Mon, 13 Apr 2020 13:37:33 +0000
Message-ID: <85043.c612901677@nixpkgs.nixlore.dev>
In-Reply-To: <85043@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#issuecomment-612901677
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least a few of those `systemd` options will break many web applications I have to host so personally I won't be opening a PR to do that yet.

Change to `ProtectHome = false;` or
```
+      sandboxWriteDir = mkOption {
+        type = types.listOf types.str;
+        default = [ "/var/www" "/var/data" ];
+        example = [ "/home/user/apache-www" ];
+        description = "
+          Allow writing files In directories to in sandboxing mode.
+        ";
+      };

...
         serviceConfig = {
...
+          # Access write directoryes
+          ReadWritePaths = [ "sandboxWriteDir" ];
```
> @Izorkin can you provide details from your configuration file please?
```
  services.httpd = {
    enable = true;
    package = pkgs.apacheHttpd;
    adminAddr = "name@doname.com";
    enablePHP = true;
    mpm = "prefork";
    extraModules = [
      { name = "deflate";    path = "${pkgs.apacheHttpd}/modules/mod_deflate.so"; }
      { name = "status";     path = "${pkgs.apacheHttpd}/modules/mod_status.so"; }
      { name = "proxy_fcgi"; path = "${pkgs.apacheHttpd}/modules/mod_proxy_fcgi.so"; }
      { name = "remoteip";   path = "${pkgs.apacheHttpd}/modules/mod_remoteip.so"; }
    ];
    logFormat = "combined";
    extraConfig = ''
      AddDefaultCharset utf-8
      RemoteIPHeader X-Forwarded-For
        <IfModule mod_include.c>
          Options +Includes
          AddType text/html .shtml
          AddOutputFilter INCLUDES .shtm .shtml
        </IfModule>
      <Location /server-status>
        SetHandler server-status
        Order Deny,Allow
        Deny from all
        Allow from 127.0.0.1
      </Location>
    '';
    virtualHosts = {
      "_default_" = {
        enableSSL = false;
        documentRoot = "${pkgs.apacheHttpd}/htdocs";
        extraConfig = ''
          DirectoryIndex index.html
          <Directory "${pkgs.apacheHttpd}/htdocs">
            Order Deny,Allow
            Deny from all
            Allow from 127.0.0.1
          </Directory>
        '';
      };
      "_my_site" = {
        serverAliases = [ "www._my_site" ];
        forceSSL = true;
        enableACME = true;
        documentRoot = "/var/data/www";
        logFormat = "combined";
        extraConfig = ''
          DirectoryIndex index.php
          <Directory "/var/data/www">
              AllowOverride All
              <IfModule mod_deflate.c>
                SetOutputFilter DEFLATE
              </IfModule>
              <IfModule mod_include.c>
                Options +Includes
              </IfModule>
          </Directory>
        '';
      };
    };
  };
```
