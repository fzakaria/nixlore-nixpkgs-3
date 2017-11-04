From: "jeremy-moschner" <jeremy-moschner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Physical interface attached to openvswitch bridge is not brought up on boot (NixOS 17.09)
Date: Sat, 04 Nov 2017 05:23:34 +0000
Message-ID: <31070.c341873315@nixpkgs.nixlore.dev>
In-Reply-To: <31070@nixpkgs.nixlore.dev>
References: <31070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31070#issuecomment-341873315
X-GitHub-Login: jeremy-moschner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestions @jokogr .  I was able to get this working and solve my other problem (maintaining openvswitch config).  Here is what I ended up using:

```
  virtualisation.vswitch.enable = true;
  virtualisation.vswitch.resetOnStart = true;
  networking.vswitches =
    { ovsbr0.interfaces = [ "enp0s20f1" ];
      ovsbr1.interfaces = [ "enp0s20f3" ];
    };
  networking.interfaces.enp0s20f2.ipAddress = "192.168.1.15";
  networking.interfaces.enp0s20f2.prefixLength = 24;
  networking.vswitches.ovsbr0.extraOvsctlCmds = "
                         set Bridge ovsbr0 rstp_enable=true
                         set Bridge ovsbr0 other_config:rstp-priority=8192
                       ";

  networking.enableIPv6 = false;
  networking.defaultGateway = "192.168.1.1";
  networking.nameservers = [ "192.168.1.1" ];
  networking.useDHCP = false;
```

Note that I'm using a separate physical interface for SSH on the host.  This isn't strictly required, but I had the interfaces to spare.
