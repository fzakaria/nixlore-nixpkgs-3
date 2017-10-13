From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DHCP fails on latest 17.09-small
Date: Fri, 13 Oct 2017 18:52:03 +0000
Message-ID: <30395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30395
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On the latest nixos-17.09-small release dhcp configuration fails on my system. I have no explicit network configuration set, so it uses dhcpcd. Switching from a previous nixos version works until boot. In the journal I see (XX for privacy)

```
Oct 13 20:22:24 server dhcpcd[1130]: dev: loaded udev
Oct 13 20:22:24 server dhcpcd[1130]: enp10s0: waiting for carrier
Oct 13 20:22:24 server dhcpcd[1130]: libudev: received NULL device
Oct 13 20:22:24 server dhcpcd[1130]: libudev: received NULL device
Oct 13 20:22:25 server dhcpcd[1130]: libudev: received NULL device
Oct 13 20:22:27 server dhcpcd[1130]: enp10s0: carrier acquired
Oct 13 20:22:27 server dhcpcd[1130]: DUID 00:01:00:01:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX
Oct 13 20:22:27 server dhcpcd[1130]: enp10s0: IAID XX:XX:XX:XX
Oct 13 20:22:27 server dhcpcd[1130]: enp10s0: adding address fe80::XXXX:XXXX:XXXX:XXXX
Oct 13 20:22:27 server dhcpcd[1130]: libudev: received NULL device
Oct 13 20:22:28 server dhcpcd[1130]: enp10s0: soliciting an IPv6 router
Oct 13 20:22:28 server dhcpcd[1130]: dhcp_open: enp10s0: Cannot allocate memory
```

`free` shows over 7GB of free memory.

### Steps to reproduce

Boot to 17.09.1594.6b8dc0e9eb with "default" network options.

## Technical details

* System: 17.09.1594.6b8dc0e9eb (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1594.6b8dc0e9eb"
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30395
