From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Network Manager not working on latest nixos unstable small
Date: Fri, 13 Oct 2017 08:26:17 +0000
Message-ID: <30384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30384
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using Nixos Unstable Small I updated today and upon reboot I noticed, that I did not get any ipv4 address anymore. Rebooting into previous generation works fine.

Below is reboot into unworking network manager and then again into previous generation:
```
-- Reboot --
journalctl -u network-manager.service
[...]
Okt 13 10:07:51 subi systemd[1]: Starting Network Manager...
Okt 13 10:08:02 subi systemd[1]: Started Network Manager.
Okt 13 10:08:05 subi dhclient[31529]: Can't install packet filter program: Cannot allocate memory
Okt 13 10:08:05 subi dhclient[31529]: 
Okt 13 10:08:05 subi dhclient[31529]: If you think you have received this message due to a bug rather
Okt 13 10:08:05 subi dhclient[31529]: than a configuration issue please read the section on submitting
Okt 13 10:08:05 subi dhclient[31529]: bugs on either our web page at www.isc.org or in the README file
Okt 13 10:08:05 subi dhclient[31529]: before submitting a bug.  These pages explain the proper
Okt 13 10:08:05 subi dhclient[31529]: process and the information we find helpful for debugging..
Okt 13 10:08:05 subi dhclient[31529]: 
Okt 13 10:08:05 subi dhclient[31529]: exiting.
Okt 13 10:08:07 subi NetworkManager[16977]: <warn>  [1507882087.1029] dhcp6 (enp4s0): hostname is not a FQDN, it will be ignored
Okt 13 10:08:07 subi dhclient[32584]: XMT: Confirm on enp4s0, interval 930ms.
Okt 13 10:08:07 subi dhclient[32584]: RCV: Reply message on enp4s0 from fe80::da58:d7ff:fe00:1d94.
Okt 13 10:08:07 subi dhclient[32584]: message status code NotOnLink.
Okt 13 10:08:08 subi dhclient[32584]: XMT: Solicit on enp4s0, interval 1010ms.
Okt 13 10:08:08 subi dhclient[32584]: RCV: Advertise message on enp4s0 from fe80::da58:d7ff:fe00:1d94.
Okt 13 10:08:09 subi dhclient[32584]: XMT: Request on enp4s0, interval 910ms.
Okt 13 10:08:09 subi dhclient[32584]: RCV: Reply message on enp4s0 from fe80::da58:d7ff:fe00:1d94.
Okt 13 10:09:06 subi systemd[1]: Stopping Network Manager...
Okt 13 10:09:06 subi systemd[1]: Stopped Network Manager.
-- Reboot --
Okt 13 10:11:10 subi systemd[1]: Starting Network Manager...
Okt 13 10:11:21 subi systemd[1]: Started Network Manager.
Okt 13 10:11:24 subi dhclient[26179]: DHCPREQUEST on enp4s0 to 255.255.255.255 port 67
Okt 13 10:11:24 subi dhclient[26179]: DHCPACK from 10.10.10.1
Okt 13 10:11:24 subi dhclient[26179]: bound to 10.10.10.199 -- renewal in 18412 seconds.
Okt 13 10:11:26 subi NetworkManager[11064]: <warn>  [1507882286.1804] dhcp6 (enp4s0): hostname is not a FQDN, it will be ignored
Okt 13 10:11:26 subi dhclient[27463]: XMT: Confirm on enp4s0, interval 1050ms.
Okt 13 10:11:26 subi dhclient[27463]: RCV: Reply message on enp4s0 from fe80::da58:d7ff:fe00:1d94.
Okt 13 10:11:26 subi dhclient[27463]: message status code NotOnLink.
Okt 13 10:11:27 subi dhclient[27463]: XMT: Solicit on enp4s0, interval 1040ms.
Okt 13 10:11:27 subi dhclient[27463]: RCV: Advertise message on enp4s0 from fe80::da58:d7ff:fe00:1d94.
Okt 13 10:11:28 subi dhclient[27463]: XMT: Request on enp4s0, interval 1030ms.
Okt 13 10:11:28 subi dhclient[27463]: RCV: Reply message on enp4s0 from fe80::da58:d7ff:fe00:1d94.
```
**Non-working** manifest.nix:

`[ { meta = { }; name = "nixos-18.03pre117727.393a2ea979"; out = { outPath = "/nix/store/0afpn6kw95cwzcxfb6vaadkk1fn62inj-nixos-18.03pre117727.393a2ea979"; }; outPath = "/nix/store/0afpn6kw95cwzcxfb6vaadkk1fn62inj-nixos-18.03pre117727.393a2ea979"; outputs = [ "out" ]; system = "x86_64-linux"; type = "derivation"; } ]`

**Working** manifest.nix:
`[ { meta = { }; name = "nixos-18.03pre117649.8c667cc810"; out = { outPath = "/nix/store/b5xa222i2kky980rc71ha35i9f9h1m05-nixos-18.03pre117649.8c667cc810"; }; outPath = "/nix/store/b5xa222i2kky980rc71ha35i9f9h1m05-nixos-18.03pre117649.8c667cc810"; outputs = [ "out" ]; system = "x86_64-linux"; type = "derivation"; } ]`

## Technical details

**Booted into working** generation:

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`18.03pre117649.8c667cc810 (Impala)`

* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.15`

* Nixpkgs version: (run `nix-instantiate --eval "<nixpkgs>" -A lib.nixpkgsVersion`)
`"18.03pre117727.393a2ea979"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30384
