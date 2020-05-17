From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Sun, 17 May 2020 21:03:39 +0000
Message-ID: <74283.c629860337@nixpkgs.nixlore.dev>
In-Reply-To: <74283@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#issuecomment-629860337
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the requirement of having to reboot after enabling this:
Skimming through this, I don't think the udev rule should only fire on boot.

There might be some bugs in our activation script, that cause an additional target to not start during activation, but the only udev rule added should fire as soon as `srp_daemon` is started.

When it comes to the interface network configuration, you might want to switch to the networkd backend (which shouldn't be as racy as the scripted one).

With it, you can also specify a broadcast address via [`Broadcast=`](https://systemd.network/systemd.network.html#Broadcast=) - if it's not calculated properly with networkd already, which I'd assume it will:

```
networking = {
    hostName = "stcg-us-0005-11";
    hostId = "b08b87f6";
    useDHCP = false;
    useNetworkd = true;
    interfaces.enp24s0f0.useDHCP = true;
    ib-interfaces.enable = true;
};
systemd.network.networks."01-ibp59s0" = {
  name = "ibp59s0";
  address = ["172.16.1.111/24"];
  networkConfig.Broadcast = "172.16.1.255";
};
```
