From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gogs: init module
Date: Sat, 08 Oct 2016 16:21:49 +0000
Message-ID: <19363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19363
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #19361.
Implements a NixOS module for the Go Git Service. Based on @valeriangalliat's [nixos-gogs](https://github.com/valeriangalliat/nixos-gogs).

Example usage:

``` nix
services.gogs = {
  enable = true;
  stateDir = "/var/www/gogs";
  database = {
    type = "sqlite3";
    path = "/var/www/gogs/gogs.db";
  };
  appName = "gogs-test";
  repositoryRoot = "/var/www/git";
  domain = "test.net";
  rootUrl = "http://test.net:8080";
  httpPort = 8080;
  useWizard = false;
  extraConfig = ''
    [server]
    START_SSH_SERVER = true
    SSH_PORT = 3000
  '';
};
```

cc @valeriangalliat @kamilchm @yorickvP

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19363
base-commit: 86b74fb76b41b34279118c0909504d81a094d967
