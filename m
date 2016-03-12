From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: containers with extraModules in host
Date: Sat, 12 Mar 2016 00:42:33 +0000
Message-ID: <13852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13852
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux Rizilab 4.3.4 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
- System: 15.09.1076.9220f03 (Dingo)
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version:"15.09.1076.9220f03"
## Describe your issue here

I create new containers called beHaskell with this configuration
```
{ config, lib, pkgs, ... }:

with lib;

{ boot.isContainer = true;
  networking = {
    hostName = mkDefault "behaskell";
    useDHCP = false;
    firewall.enable = false;
    firewall.allowedTCPPorts = [ 80 443 ];

  };

  services = {
    #openssh.enable = true;
  };

  users = {
    mutableUsers = true;
    extraUsers.Rizilab = {
      createHome = true;
      uid = 1001;
      extraGroups = [ "wheel" ];
      home = "/home/Rizilab";
      description = "Development Account";
      useDefaultShell = true;
    };
  };

}
```
when i tried to do `nix-channel --update` i cannot connect to the internet, i tried to ping google.com in my containers and it cannot connect.

so, i add containers configuration in my host /etc/nixos/configuration.nix like this:
```
 containers = {
    # behaskell is containers for learning haskell
    behaskell = {
      config = 
        { config, pkgs, ... }:
        {
          boot = {
            kernelPackages = pkgs.linuxPackages_latest;
            kernelModules = ["e1000e"];
          };
          #privateNetwork = true;

      };
    };
  };
```
i add the kernelModules = [ "e1000e"], then `nixos-rebuild switch` in my host. It build perfectly and nothing happened. I can connect to my beHaskell container and do `nix-channel --update` and `nixos-rebuild switch`

the problem occurs when i tried to do nixos-container show-ip beHaskell from my host, the error says

`/run/current-system/sw/bin/nixos-container: cannot get IP address`

then i tried to add the following code:
```
hostAddress = "10.10.0.1";
localAddress = "10.10.0.2";

```
to the container attribute in my host configuration.nix, and when i tried to do "nixos-rebuild switch" it got an error :

`The option`containers.beHaskell.hostAddress' defined in `<unknown-file>' does not exist.`
### Expected result

10.10.0.2
### Actual result

`/run/current-system/sw/bin/nixos-container: cannot get IP address`

and after add the localAddress and hostAddress:

`The option`containers.beHaskell.hostAddress' defined in `<unknown-file>' does not exist.`
### Steps to reproduce
1. nixos-container create beHaskell
2. nixos-container start beHaskell
3. nixos-container root-login beHaskell
4. nano /etc/nixos/configuration.nix
5. add the configuration above
6. in host, nixos-rebuild switch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13852
