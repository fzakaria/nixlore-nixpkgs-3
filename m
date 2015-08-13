From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add support for Ubuntu Fan Networking
Date: Thu, 13 Aug 2015 17:50:48 +0000
Message-ID: <9188.c130777856@nixpkgs.nixlore.dev>
In-Reply-To: <9188@nixpkgs.nixlore.dev>
References: <9188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9188#issuecomment-130777856
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example of how Fan networking can be used with Docker:

``` nix
{ config, lib, pkgs, ... }:

{
  # Enable the Fan:
  networking.ubuntu-fan.enable = true;

  # The ubuntu-fan service will load /etc/network/fan if it exists,
  # so we can configure our fans here:
  environment.etc."network/fan".text = ''
    10.0.0.0/8 172.16.3.4/16 dhcp
  '';

  # Alternatively:
  #networking.localCommands = ''
  #  ${pkgs.fanctl}/bin/fanctl up 10.0.0.0/8 172.16.3.4/16 dhcp
  #'';

  # Start docker, and use the Fan bridge:
  virtualisation.docker.enable = true;
  virtualisation.docker.extraOptions = "--bridge=fan-10-3-4 --mtu=1480 --iptables=false";

  # Use the Fan Networking patches from Ubuntu:
  nixpkgs.config.packageOverrides = super: let self = super.pkgs; in rec {
    linux_3_18 = super.linux_3_18.override {
      kernelPatches = super.linux_3_18.kernelPatches ++ [ self.kernelPatches.ubuntu_fan ];
    };
  }
}
```
