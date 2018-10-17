From: "wilkis3" <wilkis3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cron: locale to en_US.UTF-8 ... failed
Date: Wed, 17 Oct 2018 19:52:30 +0000
Message-ID: <48642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48642
X-GitHub-Login: wilkis3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
*/2  *  *  *  * nextcloud /run/current-system/sw/bin/php -f /var/nextcloud/cron.php
```
This cron job have been return permanent:
```
Setting locale to en_US.UTF-8/fr_FR.UTF-8/es_ES.UTF-8/de_DE.UTF-8/ru_RU.UTF-8/pt_BR.UTF-8/it_IT.UTF-8/ja_JP.UTF-8/zh_CN.UTF-8 failed
Please install one of these locales on your system and restart your webserver.
```

### Steps to reproduce

If I execute locale as cron job their returned:
```
LANG=en_US.UTF-8
LC_CTYPE="en_US.UTF-8"
LC_NUMERIC="en_US.UTF-8"
LC_TIME="en_US.UTF-8"
LC_COLLATE="en_US.UTF-8"
LC_MONETARY="en_US.UTF-8"
LC_MESSAGES="en_US.UTF-8"
LC_PAPER="en_US.UTF-8"
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT="en_US.UTF-8"
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=en_US.UTF-8
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.9, NixOS, 19.03pre155751.45a419ab5a2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre155751.45a419ab5a2, nixpkgs-19.03pre153075.8a41a11d669"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48642
