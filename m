From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpfpm: add options
Date: Mon, 01 Jul 2019 11:35:34 +0000
Message-ID: <63962.c507228083@nixpkgs.nixlore.dev>
In-Reply-To: <63962@nixpkgs.nixlore.dev>
References: <63962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63962#issuecomment-507228083
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse globalPhpOptions allows you to set global parameters.
Example config with tcp connection:
```
  services.phpfpm = {
    globalExtraConfig = ''
      rlimit_files = 131072
      rlimit_core = unlimited
    '';
    globalPhpOptions = ''
      display_errors = off
      display_startup_errors = off
      open_basedir = /dev/urandom:/proc/cpuinfo:/proc/meminfo:/etc/ssl/certs:/var/www
      disable_functions = exec,passthru,shell_exec,system
      date.timezone = "Europe/Moscow"
    '';
    pools = {
      "example-php72" = {
        listenTCP = "127.0.0.1:9002";
        phpPackage = pkgs.php72;
        user = "nginx";
        group = "nginx";
        phpOptions = ''
          ; Extensions
          extension = ${pkgs.php72Packages.apcu}/lib/php/extensions/apcu.so
          extension = ${pkgs.php72Packages.imagick}/lib/php/extensions/imagick.so
          extension = ${pkgs.php72Packages.memcached}/lib/php/extensions/memcached.so
          extension = ${pkgs.php72Packages.event}/lib/php/extensions/event.so
          zend_extension = ${pkgs.php72}/lib/php/extensions/opcache.so
        '';
        extraConfig = ''
          pm = dynamic
          pm.max_children = 40
          pm.start_servers = 4
          pm.min_spare_servers = 4
          pm.max_spare_servers = 12
          pm.max_requests = 500
          listen.backlog = 65536
          security.limit_extensions = .php
        '';
      };
    };
  };

```
