From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MySQL breaks when dataDir is set
Date: Tue, 28 Mar 2017 06:44:00 +0000
Message-ID: <24400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24400
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If `dataDir` is specified for `services.mysql`, MySQL system service won't start and gives an error:
```
mysql_install_db: [ERROR] unknown variable 'pid-file=/run/mysqld/mysqld.pid'
[ERROR]   Unrecognized options
mysql.service: Control process exited, code=exited status=1
```
(I don't understand why it complains about `pid-file` option when setting `dataDir`.)

### Steps to reproduce

Add this to the nix configuration:
```
services.mysql = {
  enable = true;
  package = pkgs.mysql57;
  dataDir = "/var/db/mysql";
};
```
Run `nixos-rebuild switch` and you'll see the error on `mysql.service` failing.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
# nixos-version
17.09pre104410.65593e6 (Hummingbird)
```
* Nix version: (run `nix-env --version`)
```
# nix-env --version
nix-env (Nix) 1.11.8
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09pre104410.65593e6"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24400
