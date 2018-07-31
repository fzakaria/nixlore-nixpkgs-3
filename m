From: "stocklassa" <stocklassa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default composer does not work with default php
Date: Tue, 31 Jul 2018 08:51:44 +0000
Message-ID: <44257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44257
X-GitHub-Login: stocklassa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I install the default composer it sees a different PHP version than the default PHP. The default composer fails to install packages with unspecified versions.


### Steps to reproduce
nix-env -i php
nix-env -i composer


## Technical details
➜  php_project composer update
Loading composer repositories with package information
Updating dependencies (including require-dev)
Your requirements could not be resolved to an installable set of packages.
 
  Problem 1
    - Installation request for phpstan/phpstan ^0.10.2 -> satisfiable by phpstan/phpstan[0.10.2].
    - phpstan/phpstan 0.10.2 requires php ~7.1 -> your PHP version (5.6.36) does not satisfy that requirement.
  Problem 2
    - phpunit/phpunit 7.2.7 requires php ^7.1 -> your PHP version (5.6.36) does not satisfy that requirement.
    - phpunit/phpunit 7.2.6 requires php ^7.1 -> your PHP version (5.6.36) does not satisfy that requirement.
    - phpunit/phpunit 7.2.5 requires php ^7.1 -> your PHP version (5.6.36) does not satisfy that requirement.
    - phpunit/phpunit 7.2.4 requires php ^7.1 -> your PHP version (5.6.36) does not satisfy that requirement.
    - phpunit/phpunit 7.2.3 requires php ^7.1 -> your PHP version (5.6.36) does not satisfy that requirement.
    - phpunit/phpunit 7.2.2 requires php ^7.1 -> your PHP version (5.6.36) does not satisfy that requirement.
    - phpunit/phpunit 7.2.1 requires php ^7.1 -> your PHP version (5.6.36) does not satisfy that requirement.
    - phpunit/phpunit 7.2.0 requires php ^7.1 -> your PHP version (5.6.36) does not satisfy that requirement.
    - Installation request for phpunit/phpunit ^7.2 -> satisfiable by phpunit/phpunit[7.2.0, 7.2.1, 7.2.2, 7.2.3, 7.2.4, 7.2.5, 7.2.6, 7.2.7].
 
➜  php_project php -v
PHP 7.2.7 (cli) (built: Jun 19 2018 14:40:28) ( ZTS )
Copyright (c) 1997-2018 The PHP Group
Zend Engine v3.2.0, Copyright (c) 1998-2018 Zend Technologies


➜  ~ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                                                              ~
these paths will be fetched (0.32 MiB download, 1.90 MiB unpacked):
  /nix/store/5hszvi0hczzh25mmsz5rkb9qa758c10p-bash-4.4-p12-dev
  /nix/store/bkx6rzqciq0sdn1z5liard33ffvv1n3s-bash-4.4-p12-doc
copying path '/nix/store/bkx6rzqciq0sdn1z5liard33ffvv1n3s-bash-4.4-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/5hszvi0hczzh25mmsz5rkb9qa758c10p-bash-4.4-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.03.132847.aec217852f2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44257
