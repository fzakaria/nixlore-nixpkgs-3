From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm fails to start the greeter
Date: Sat, 12 Apr 2014 10:57:05 +0000
Message-ID: <2065.c40277557@nixpkgs.nixlore.dev>
In-Reply-To: <2065@nixpkgs.nixlore.dev>
References: <2065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2065#issuecomment-40277557
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on the `release-13.10` branch with the following:

```
ollie@nixos ~/nixpkgs> cat lightdm.nix 
{ config, pkgs, ... }:
{
    services.xserver.enable = true;
    services.xserver.displayManager.lightdm.enable = true;
}
ollie@nixos ~/nixpkgs> env NIXOS_CONFIG=/home/ollie/nixpkgs/lightdm.nix nixos-rebuild build-vm -I /home/ollie
building Nix...
building the system configuration...

Done.  The virtual machine can be started by running ./result/bin/run-nixos-vm.
```

The VM starts and I can login as root.

Any suggestions on other things to test?
