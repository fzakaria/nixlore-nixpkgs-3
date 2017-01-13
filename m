From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When creating a bridge interface, the bridge doesn't appear
Date: Fri, 13 Jan 2017 00:55:26 +0000
Message-ID: <16230.c272331072@nixpkgs.nixlore.dev>
In-Reply-To: <16230@nixpkgs.nixlore.dev>
References: <16230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16230#issuecomment-272331072
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I do not like the way proposed by Nixos for network configuration. These brittle generated scripts can not be the replacement for a proper network configuration. 

What I use: Fortunately there is systemd-networkd which provides an answer to almost all configuration issues one might have. In Nixos 16.09 there is already systemd-networkd module, which I however do recommend in the current form for the reasons provided here: https://github.com/NixOS/nixpkgs/pull/20482

In the linked pull request I added an `extraConfig` option which is a much more straight forward way to configure networkd compared to figuring out how to please the incomplete, sometimes wrong option set provided by the module itself. (the pull-request will be available in 17.03 - maybe I could backport it) 

All available options of systemd-networkd can be looked up in the corresponding excellent manpages: `systemd.network` and `system.netdev` including examples.

Bridges can be configured the following way:

```
systemd.network = {
  enable = true;
  netdevs.br0.netdevConfig = {
    Name = "br0";
    Type = "bridge";
  };
  networks = {
    br0.extraConfig = ''
      [Match]
      Name = br0

      [Network]
      DHCP = both
    '';
   enp4s0.extraConfig = ''
     [Match]
     Name=enp4s0

     [Network]
     Bridge=br0
   '';
   wlp5s0.extraConfig = ''
     [Match]
     Name=wlp5s0

     [Network]
     Bridge=br0
   '';
  }
}
```
