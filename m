From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos/network-interfaces: Assert that bridges can get an address via DHCP
Date: Wed, 08 Apr 2020 21:57:39 +0000
Message-ID: <84221.r390360886@nixpkgs.nixlore.dev>
In-Reply-To: <84221@nixpkgs.nixlore.dev>
References: <84221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84221#pullrequestreview-390360886
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built the config that was supposed to fail in the OP:
```nix
networking = {
    bridges.br0 = {
      interfaces = [ "enp2s0" "enp3s0" ];
    };
    interfaces = {
      br0.useDHCP = true;
      enp2s0.useDHCP = false;
      enp3s0.useDHCP = false;
    };
  };
```
and got this assertion error:
```
error: 
Failed assertions:
- 	  br0 is a bridge, while `networking.useDHCP` is enabled.
	  Dhcpcd doesn't give IPv4 addresses to bridges by default anymore, so you have
	  to set `networking.useDHCP = false` and then whitelist every
	  interface you need DHCP on with `networking.interfaces.<name?>.useDHCP = true`.
	
(use '--show-trace' to show detailed location information)
```
I built the config that should fail and it is currently building :+1:

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
