From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shaarli: init at 0.7.0
Date: Wed, 12 Oct 2016 16:31:10 +0000
Message-ID: <19491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19491
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Added the [Shaarli](https://github.com/shaarli/Shaarli) PHP web app.

---

Exposes `$SHAARLI_CONFIG` for configuration. Example configuration (without credentials):
``` json
<?php /*
{
    "resource": {
        "data_dir": "\/var\/lib\/shaarli",
        "config": "\/var\/lib\/shaarli\/config.json.php",
        "datastore": "\/var\/lib\/shaarli\/datastore.php",
        "ban_file": "\/var\/lib\/shaarli\/ipbans.php",
        "updates": "\/var\/lib\/shaarli\/updates.txt",
        "log": "\/var\/lib\/shaarli\/log.txt",
        "update_check": "\/var\/lib\/shaarli\/lastupdatecheck.txt",
        "raintpl_tmp": "\/var\/lib\/shaarli\/tmp",
        "thumbnails_cache": "\/var\/lib\/shaarli\/cache",
        "page_cache": "\/var\/lib\/shaarli\/pagecache"
    },
    "updates": {
        "check_updates": false
    }
}
*/ ?>
```
---

To use a custom template, set `"raintpl_tpl"`, rewrite the templates `includes.html` to use absolute URLs by appending a `#` and configure your web server to serve `${pkgs.shaarli}/inc`.
For example:
`<link type="text/css" rel="stylesheet" href="/material/styles.min.css#" />` and `find -name "*.html" | xargs sed -i 's,png",png#",g'`
``` nginx
location ^~ /material {
  root /var/lib/shaarli/material-theme/build;
}
location ^~ /images {
  alias /var/lib/shaarli/material-theme/images;
}
```
---
###### Things done
- [x] Tested using sandboxing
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
GitHub: https://github.com/NixOS/nixpkgs/pull/19491
base-commit: ef12f4eab193e3e2e30a2d02f3ec190012c011af
