From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nextcloud: init at 10.0.0
Date: Mon, 19 Sep 2016 13:53:53 +0000
Message-ID: <18761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18761
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Based on the OwnCloud package, added the latest NextCloud 9.0 and NextCloud 10.0 packages.
Added an up-to-date patch that implements the possibility to specify a configuration file via environment variables, as seen [here](https://github.com/NixOS/nixpkgs/blob/staging/pkgs/servers/owncloud/default.nix#L18).

To use with nginx:

```
…
root ${pkgs.nextcloud};
…
location ~ \.php(?:$|/) {
  …
  fastcgi_param NEXTCLOUD_CONFIG_DIR '/etc/nextcloud';
  …
}
…
location ^~ /apps {
  alias /var/www/nextcloud-apps;
}
…
```

Additional NextCloud configuration options needed:

``` php
…
'datadirectory' => '/var/www/nextcloud-data',
'apps_paths' =>
 array(
  0 =>
   array(
    'path' => '/var/www/nextcloud-apps',
    'url' => '/apps',
    'writable' => true,
  ),
),
…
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

/cc @matejc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18761
base-commit: adfcc2d9531e78bf6a9e3b56e2f4fc873cb3d87b
