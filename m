From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Tue, 03 Jul 2018 09:46:43 +0000
Message-ID: <35127.c402082867@nixpkgs.nixlore.dev>
In-Reply-To: <35127@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#issuecomment-402082867
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@netixx I have been using your changes for more than 2 months with the following config:

```
  virtualisation.vswitch = {
    enable = true;
    resetOnStart = true;
    package = pkgs.openvswitch-lts;
  };

  networking.vswitches.vs0 = {
    interfaces = {
      "eno1" = {};
      "mgmt0" = {
        type = "internal";
      };
    };
  };

  networking.interfaces.mgmt0 = {
    ipv4.addresses = [{
      address = "192.168.1.10";
      prefixLength = 24;
    }];
  };

  networking.defaultGateway = "192.168.1.1";

  networking.nameservers = [ "1.1.1.1" ];
```

The problem with that setup is that **after a while** (so in the beginning / after a reboot everything is fine) the machine becomes unreachable via SSH, although I can ping it. Do you have any idea what it could be wrong?
