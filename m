From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgis extension doesn't work
Date: Tue, 17 May 2016 07:59:45 +0000
Message-ID: <15512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15512
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not able to create postgis extension
### Steps to reproduce
```
$ psql -U postgres -h localhost -c "create database dummy"
CREATE DATABASE

$ psql -U postgres -h localhost -d dummy -c "create extension postgis"
ERROR:  could not access file "$libdir/postgis-2.2": No such file or directory
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre83703.0373eb8 (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre83703.0373eb8"
```
...
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql95;
    extraPlugins = [ (pkgs.postgis.override { postgresql = pkgs.postgresql95; }).v_2_2_1 ];
  };
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15512
