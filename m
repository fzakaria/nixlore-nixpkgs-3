From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] re owncloud latest
Date: Wed, 02 Dec 2015 20:44:20 +0000
Message-ID: <11412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11412
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the rebase went a bit wrong I decided to help @aborsu (https://github.com/NixOS/nixpkgs/pull/10514) with that
by creating a new branch from master and cherry-picking his commits into, that how this pull request started.
@aborsu: do check the commits if I missed something when cherry-picking commits.

@aborsu: I have reviewed your code, looks solid, and specially... it works great, I will merge it as soon as travis-ci goes green and that you recheck the commits.
I have tried with multiple versions of owncloud and this is config for `nixos-container`:

```
{ config, lib, pkgs, ... }:
with lib;
{ boot.isContainer = true;
  networking.hostName = mkDefault "owncloud";
  networking.useDHCP = false;
  services = {
    httpd = {
      enable = true;
      adminAddr="some@email.beje";
      enablePHP = true;
      virtualHosts = [
        {
          extraSubservices = [
            {
              serviceType = "owncloud";
              dbUser = "owncloud";
              dbPassword = "SECRET";
              adminUser = "owncloud";
              adminPassword = "SECRET";
              package = pkgs.owncloud82;
            }
          ];
        }
      ];
    };
    postgresql.enable = true;
  };
}
```

I think there is no need for https://github.com/NixOS/nixpkgs/pull/10514 to exist anymore so it should be closed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11412
base-commit: 69b6125edfb1fac37cc805fb9e8c240bc2f18ab1
