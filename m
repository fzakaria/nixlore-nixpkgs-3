From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: how to set priority (metric) of different network interfaces?
Date: Fri, 28 Apr 2017 15:00:31 +0000
Message-ID: <25278.c298021830@nixpkgs.nixlore.dev>
In-Reply-To: <25278@nixpkgs.nixlore.dev>
References: <25278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25278#issuecomment-298021830
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the default behaviour of dhcpcd which we are using by default for DHCP. The metric of interface routes can currently only be changed in `networking.dhcpcd.extraConfig` with for instance:

```
      interface enp0s25
      metric 100

      interface vpn
      metric 42

      interface wlp3s0
      metric 200

      ssid myhomewifi
      metric 23
```

And dhcpcd even lets you configure options by ssid. :smile: See the `dhcpcd.conf(5)` manpage for more information about configuring dhcpcd.

But it would probably make sense to add these options into the NixOS modules system. We're currently also missing a module for setting static routes apart from the default gateway.

Another hint: the `route` command is deprecated. You should use the `iproute2` suite with `ip route` instead. [Here is a cool overview](http://baturin.org/docs/iproute2/).
