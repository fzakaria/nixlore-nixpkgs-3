From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxc commands completion not available
Date: Wed, 11 Sep 2019 16:14:39 +0000
Message-ID: <68508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68508
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Lxc subcommands auto completion is not available e.g.

**To Reproduce**
`configuration.nix`
```
  virtualisation.lxc = {
    enable = true;
    lxcfs.enable = true;
    defaultConfig = "lxc.include = ${pkgs.lxcfs}/share/lxc/config/common.conf.d/00-lxcfs.conf";
  };

  virtualisation.lxd.enable = true;
```

**Expected behavior**
```
lxc ex [tab] -> lxc exec

lxc exec [tab] -> should list available containers
```

** References **
https://github.com/lxc/lxd/blob/master/scripts/bash/lxd-client

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68508
