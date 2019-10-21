From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager pegs a CPU when many networks are available
Date: Mon, 21 Oct 2019 16:22:27 +0000
Message-ID: <71556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71556
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When my laptop is in an area with many available networks, `NetworkManager` eats one CPU permanently.

I'm pretty sure the condition is the networks being available, since:
- It doesn't happen to me at home, where there are fewer networks.
- It happens even if my laptop is not connected to the network.

I'm not sure if this is a nixpkgs issue or an upstream issue, but I'm opening it here first in case it's something to do with how we've configured things.

There's nothing in the journal, but `dbus-monitor` reveals a *huge* amount of dbus traffic from `NetworkManager`. I've attached a snippet of `dbus-monitor --profile` (I was going to add the full output of `dbus-monitor` but it generated >80MB in about 20s!). It seems very repetitive, but I have no idea what's normal here.
[dbus-monitor-sample.txt](https://github.com/NixOS/nixpkgs/files/3751901/dbus-monitor-sample.txt)


**Additional context**

Here are the networking-relevant settings from my configuration:

```
  networking = {
    networkmanager = { 
      enable = true;
      appendNameservers = [ "8.8.8.8" ]; 
    };
    firewall.enable = false;
    nameservers = [ "8.8.8.8" ];

  };

  services.avahi = {
    enable = true;
    nssmdns = true;
    publish.enable = true;
    ipv6 = true;
  };
```

I tried stopping avahi, but that doesn't seem to make any difference (which is unsurprising given that the problem occurs even when not connected to the network).

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 20.03pre196836.1c40ee6fc44 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(michael): `""`
 - channels(root): `"nixos-20.03pre196836.1c40ee6fc44, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module: networking.networkmanager
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71556
