From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cockpit
Date: Fri, 15 Apr 2022 11:45:47 +0000
Message-ID: <38161.c1100058607@nixpkgs.nixlore.dev>
In-Reply-To: <38161@nixpkgs.nixlore.dev>
References: <38161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38161#issuecomment-1100058607
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another take on it
```nix
{ pkgs, config, lib, ... }:
let
  nur-no-pkgs = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {};
in {

  imports = [
    nur-no-pkgs.repos.dukzcry.modules.cockpit
  ];

  services.cockpit = {
    enable = true;
    port = 9090;
  };

}
```

Tested features:
- Logs
- Virtual Machines (cockpit-machines module, **only managing works, creation of new VMs doesn't work**)
- Services
- Terminal

Code:
https://github.com/repos-holder/nur-packages/blob/master/pkgs/cockpit/default.nix
https://github.com/repos-holder/nur-packages/blob/master/pkgs/cockpit/machines.nix
https://github.com/repos-holder/nur-packages/blob/master/pkgs/libvirt-dbus.nix
https://github.com/repos-holder/nur-packages/blob/master/modules/cockpit.nix
