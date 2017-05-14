From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Firewall should automatically allow ports for enabled services.
Date: Sun, 14 May 2017 21:20:50 +0000
Message-ID: <19504.c301340795@nixpkgs.nixlore.dev>
In-Reply-To: <19504@nixpkgs.nixlore.dev>
References: <19504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19504#issuecomment-301340795
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
> Le 6 mai 2017 à 15:27, Roger Qiu <notifications@github.com> a écrit :
>
> What if enabling services, while not allowing their ports through the firewall raised an info/warning message during the nixos-rebuild. IMO this would make it lot more intuitive.

I disagree.

Opening service to the world (open firewall) should be (like current design) an active configuration from system admin.

Some services (example: web services) must be proxified to add a SSL/TLS layer.
With an auto-open rule, thoses services will be a threat.

I also have services allowed only through VPN. An auto-open port policy, would be harder to check than a default-closes policy.

example: a skipper to enable nix-serve-server only for VPN

file: nix-serve-server.nix:
included in /etc/nixos/configuration.nix

—————————

{ config, lib, pkgs, ... }:

{
  # Services
  services.nix-serve = {
    enable = true;
  };

  # Network
  networking.firewall = {
    allowedTCPPorts = [
      #5000 # would open globally for everyone
    ];
    allowedUDPPorts = [
    ];
    extraCommands = ''
      iptables  -A INPUT -i tinc.tnet -p tcp --dport 5000 -j ACCEPT
      ip6tables -A INPUT -i tinc.tnet -p tcp --dport 5000 -j ACCEPT
    '';
  };
}

—————————
