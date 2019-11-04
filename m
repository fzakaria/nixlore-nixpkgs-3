From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: fix apply global phpOptions
Date: Mon, 04 Nov 2019 11:30:25 +0000
Message-ID: <72767.c549314474@nixpkgs.nixlore.dev>
In-Reply-To: <72767@nixpkgs.nixlore.dev>
References: <72767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72767#issuecomment-549314474
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name of the option immediately shows that it applies to all pools.
Before:
```
  services.phpfpm = {
    phpOptions = ''
      date.timezone = "Europe/Moscow"
      error_log = /var/log/phpfpm.log
      session.save_handler = memcached
      session.save_path = "127.0.0.1:11211"
    '';
    settings = {
      "rlimit_core" = "unlimited";
      "rlimit_files" = "131072";
    };
    pools = {
      "site-01" = {
        phpPackage = pkgs.php;
        user = "wwwrun";
        group = "wwwrun";
        phpOptions = ''
          error_log = /var/log/phpfpm-site-01.log
        '';
        settings = {
          "listen.owner" = "${cfgUser01}";
          "listen.group" = "${cfgGroup01}";
          "listen.mode" = "0600";
        };
      };
    };
  };
```

After:
```
  services.phpfpm = {
    globalPhpOptions = ''
      date.timezone = "Europe/Moscow"
      error_log = /var/log/phpfpm.log
      session.save_handler = memcached
      session.save_path = "127.0.0.1:11211"
    '';
    globalSettings = {
      "rlimit_core" = "unlimited";
      "rlimit_files" = "131072";
    };
    pools = {
      "site-01" = {
        phpPackage = pkgs.php;
        user = "wwwrun";
        group = "wwwrun";
        phpOptions = ''
          error_log = /var/log/phpfpm-site-01.log
        '';
        settings = {
          "listen.owner" = "${cfgUser01}";
          "listen.group" = "${cfgGroup01}";
          "listen.mode" = "0600";
        };
      };
    };
  };
```
And here it is easy to deteсt which parameters belong to global:
```
  fpmCfgFile = pool: poolOpts: pkgs.writeText "phpfpm-${pool}.conf" ''
    [global]
    ${concatStringsSep "\n" (mapAttrsToList (n: v: "${n} = ${toStr v}") cfg.globalSettings)}
    ${optionalString (cfg.extraConfig != null) cfg.extraConfig}

    [${pool}]
    ${concatStringsSep "\n" (mapAttrsToList (n: v: "${n} = ${toStr v}") poolOpts.settings)}
    ${concatStringsSep "\n" (mapAttrsToList (n: v: "env[${n}] = ${toStr v}") poolOpts.phpEnv)}
    ${optionalString (poolOpts.extraConfig != null) poolOpts.extraConfig}
  '';

  phpIni = poolOpts: pkgs.runCommand "php.ini" {
    inherit (poolOpts) phpPackage phpOptions;
    preferLocalBuild = true;
    nixDefaults = ''
      sendmail_path = "/run/wrappers/bin/sendmail -t -i"
    '';
    globalPhpOptions = ''
      ${cfg.globalPhpOptions}
    '';
    passAsFile = [ "nixDefaults" "globalPhpOptions" "phpOptions" ];
  } ''
    cat ${poolOpts.phpPackage}/etc/php.ini $nixDefaultsPath $globalPhpOptionsPath $phpOptionsPath > $out
  '';


```
