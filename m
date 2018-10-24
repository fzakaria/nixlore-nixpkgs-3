From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker does not cooperate with Networkd
Date: Wed, 24 Oct 2018 09:39:11 +0000
Message-ID: <48981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48981
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When setting `networking.useNetworkd = true` in NixOS the internet becomes unreachable from running docker images. Restarting the docker service fixes the issue temporarily.

### Steps to reproduce

1. setup a NixOS instance with the following configuration

``` nix
# /etc/nixos/configuration.nix
{ config, pkgs, ... }:
{
  virtualisation.docker.enable = true;
  networking.useNetworkd = true;
  # other unrelated options
  imports = [
    ./hardware-configuration.nix
  ];
  boot.loader.grub = {
    enable = true;
    version = 2;
    device = "/dev/sda";
  };
  users = {
    mutableUsers = false;
    users.root.hashedPassword = "$6$8bD1e6QP$U9U3yiJpSHZ3p6.30Ueo3nTurGmgbb8TGs.WvU9Ax9CrV.jRd7EbxvLGXza4noPPkKOIHRE$  };
  services.openssh = {
    enable = true;
    permitRootLogin = "yes";
  };
  system.stateVersion = "18.09";
}
```

2. create a simple example dockerfile

``` dockerfile
# ./dockerfile
FROM ubuntu:18.04
RUN apt update && apt install -y iputils-ping
CMD ["ping", "8.8.8.8", "-c", "1"]
```

3. build the docker image

``` sh
docker build -t ping -f dockerfile .
```

4. run the pings

``` sh
ping 8.8.8.8 -c 1
docker run -it ping
docker run -it ping
systemctl restart docker.service
docker run -it ping
docker run -it ping
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.930.81f5c2698a8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48981
