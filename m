From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tt-rss service broken with mysql
Date: Sat, 24 Feb 2018 13:39:56 +0000
Message-ID: <35469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35469
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`services.tt-rss` fails with mysql (works with pgsql): Access denied.

### Steps to reproduce

I have the following service definition:
```
services.tt-rss = {
  enable = true;
  selfUrlPath = "http://localhost";
  database = {
    type = "mysql";
  };
};
```

However, `tt-rss` service fails with the following error:
```
tt-rss-pre-start[12363]: ERROR 1698 (28000): Access denied for user 'tt_rss'@'localhost'
```

I checked from the pre-start script that it's basically command similar to this that fails:

```
sudo -u tt_rss echo $(echo 'select count(*) > 0 from information_schema.tables where table_schema = schema()' | /nix/store/fw1zigv2wiai5yxhzlzsnjra11qfq15z-mariadb-10.2.12/bin/mysql -u tt_rss tt_rss)
```

I don't understand why it fails. This command works:

```
sudo -u tt_rss mysql tt_rss -u tt_rss
```

What could be wrong?

The user `tt_rss` is ensured: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/tt-rss.nix#L572

The database `tt_rss` is ensured: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/tt-rss.nix#L571

The permissions are ensured: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/tt-rss.nix#L575

Also, every user should have read access to `information_schema`.

What's wrong and how to fix?


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 18.03pre127302.e860b651d6e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre127302.e860b651d6e"`
 - channels(jluttine): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35469
