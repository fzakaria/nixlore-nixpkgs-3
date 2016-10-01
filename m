From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] php: build embedded, uwsgi: enable php plugin
Date: Sat, 01 Oct 2016 17:38:37 +0000
Message-ID: <19139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19139
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows to run uwsgi with the PHP plugin.
The plugin needs embedded PHP, so I added php70-embed. (@globin)

Usage example:

``` nginx
location ~ (index)\.php$ {
  include ${pkgs.nginx}/conf/uwsgi_params;
  uwsgi_modifier1 14;
  uwsgi_pass unix:/run/uwsgi/php.sock;
}
```

``` nix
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
        master = true;

        processes = 16;
        cheaper = 1;
        php-sapi-name = "apache";
        php-allowed-ext = [ ".php" ".inc" ];
        socket-modifier1 = 14;
        php-index = "index.php";

        php-set = "date.timezone=Europe/Berlin";
        env = "NEXTCLOUD_CONFIG_DIR=/var/www/nextcloud/config";

        plugins = [ "php" ];
      };
    };
  };
  plugins = [ "php" ];
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19139
base-commit: a4868509923aebd66b2aa9aa1d260d882e159b5e
