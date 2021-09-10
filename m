From: "elmarsto" <elmarsto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.09 upgrade may change network interface naming
Date: Fri, 10 Sep 2021 20:08:40 +0000
Message-ID: <71086.c917179875@nixpkgs.nixlore.dev>
In-Reply-To: <71086@nixpkgs.nixlore.dev>
References: <71086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71086#issuecomment-917179875
X-GitHub-Login: elmarsto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue (or one like it) just recurred for me, after a kernel version bump. It appears that `enp5s0` became `eth0` with no warning.

Suggested fix: 

 - Allow referring to network interfaces (in `configuration.nix`) by MAC address. Something along the lines of:
 ```
networking.interfacesByMac."AA:BB:CC:DD:EE:FF:00" = {
  ipv4.addresses = [....]
}
```
would also need to be able to refer by MAC address in e.g. `networking.firewall.interfaces`, and everywhere else (`networkmanager.unmanaged`, etc.)

This would be substantially more stable for config, given how mutable linux kernel ethernet interface naming scheme has become
