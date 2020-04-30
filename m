From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wordpress: Patch loader for $WORDPRESS_CONFIG
Date: Thu, 30 Apr 2020 07:00:51 +0000
Message-ID: <86377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86377
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Patch Wordpress' `wp-loader.php` to load `wp-config.php` from `$WORDPRESS_CONFIG` if the environment variable is set and the file exists.

This makes it possible to run the web application directly from the nix store, without copying all of the files like the wordpress module does.

This is the NixOS configuration I'm using to run it:
```nix
  services.nginx = {
    enable = true;
    virtualHosts = {
      "wordpress.${config.networking.domain}" = {
        root = "${pkgs.wordpress}/share/wordpress";
        locations = {
          "/" = {
            index = "index.php";
            tryFiles = "$uri $uri/ /index.php?$args";
          };
          "^~ /wp-content/".alias = "/var/www/wordpress/wp-content/";
          "~ \\.php$".extraConfig = ''
            include ${pkgs.nginx}/conf/uwsgi_params;
            uwsgi_modifier1 14;
            uwsgi_pass unix:${config.services.uwsgi.instance.vassals.php.socket};
          '';
        };
      };
    };
  };

  services.uwsgi = {
    enable = true;
    user = "nginx";
    group = "nginx";
    instance = {
      type = "emperor";
      vassals = {
        php = {
          type = "normal";
          socket = "/run/uwsgi/php.sock";
          stats = "/run/uwsgi/php-stats.sock";
          master = true;
          vacuum = true;

          php-sapi-name = "apache"; # opcode caching tweak

          php-allowed-ext = [ ".php" ".inc" ];
          socket-modifier1 = 14;
          php-index = "index.php";

          php-set = [
            "date.timezone=${config.time.timeZone}"
            "session.save_handler=files"
            "session.save_path=/tmp/sessions"
            "display_errors=off"
          ];
          env = [
            "WORDPRESS_CONFIG=/var/www/wordpress/wp-config.php"
          ];

          plugins = [ "php" ];
        };
      };
    };
    plugins = [ "php" ];
  };
```
In my `wp-config.php`, I have set `$WP_CONTENT_DIR` to a state directory:
```php
define( 'WP_CONTENT_DIR', dirname(__FILE__) . '/wp-content' );
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86377
base-commit: 43a4f128bd9b4ded3919c0ebd8c9aeb2ce5f3988
