From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fontconfig service: disable when xserver is disabled too
Date: Fri, 29 Jan 2016 16:07:55 +0000
Message-ID: <12672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12672
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fontconfig by default is not needed on systems where fonts are not actually rendered. This would be a breaking change, but with a more fine-grained approach (enabling `fontconfig` where needed) we can bring down closure sizes nicely. For example, this brings default NixOS closure (nearly empty `config`):
```
let

  config = { config, pkgs, ... }:
    {
      users = {
        mutableUsers = false;
        extraUsers.root.password = "";
      };
    };

  nixos = import <nixpkgs/nixos> {
    configuration = config;
  };

in nixos.vm
```
from 930MB down to 811MB!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12672
base-commit: ae466ba15c2f74cdd621a4fb548813b30cc524e4
