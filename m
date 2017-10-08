From: "SupraSummus" <SupraSummus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Network bridge setup fails on boot
Date: Sun, 08 Oct 2017 17:19:04 +0000
Message-ID: <30225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30225
X-GitHub-Login: SupraSummus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On NixOS wlan-eth bridge setup fails on boot while it succeeds when performed manually later. I think it may be because wireless interface is being added to bridge before hostapd transforms it into access point. (Afaik wireless interface has to be AP to be part of a bridge.)

Network configuration is:
```
  # lan ip configuration
  networking.interfaces.lan = {
    name = "lan";
    ipAddress = "10.11.13.2";
    prefixLength = 24;
    virtual = true;
  };

  # bridge wifi and eth with lan
  networking.bridges.lan.interfaces = ["wlp2s0" "enp4s0"];

  # DHCP server
  services.dhcpd4 = {
    enable = true;
    interfaces = ["lan"];
    extraConfig = <some config cut>;
  };

  # wifi access point
  services.hostapd = {
    enable = true;
    interface = "wlp2s0";
    ssid = "test";
    wpaPassphrase = "12345678";
  };
```
Right after booting `lan-netdev.service` is failed:
```
[jan@kukla:~]$ sudo systemctl --failed
[sudo] password for jan: 
  UNIT               LOAD   ACTIVE SUB    DESCRIPTION                                                                                                                                          
● dhcpd4.service     loaded failed failed DHCPv4 server                                                                                                                                        
● lan-netdev.service loaded failed failed Bridge Interface lan
[...]
```
```
[jan@kukla:~]$ sudo journalctl -b -eu lan-netdev
-- Logs begin at Thu 2017-10-05 17:30:08 CEST. --
Oct 08 18:00:06 kukla systemd[1]: Starting Bridge Interface lan...
Oct 08 18:00:07 kukla lan-netdev-start[648]: Removing old bridge lan...
Oct 08 18:00:07 kukla lan-netdev-start[648]: Adding bridge lan...
Oct 08 18:00:07 kukla lan-netdev-start[648]: RTNETLINK answers: Operation not supported
Oct 08 18:00:07 kukla systemd[1]: lan-netdev.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Oct 08 18:00:07 kukla systemd[1]: Failed to start Bridge Interface lan.
Oct 08 18:00:07 kukla systemd[1]: lan-netdev.service: Unit entered failed state.
Oct 08 18:00:07 kukla systemd[1]: lan-netdev.service: Failed with result 'exit-code'.
```
I can fix it manually by running:
```
[jan@kukla:~]$ sudo systemctl start lan-netdev
[jan@kukla:~]$ sudo systemctl start network-addresses-lan
[jan@kukla:~]$ sudo systemctl start dhcpd4
[jan@kukla:~]$ sudo systemctl --failed
0 loaded units listed. Pass --all to see loaded but inactive units, too.
To show all installed unit files use 'systemctl list-unit-files'
```
### Steps to reproduce

* setup network configuration as described above (wifi managed by hostapd added to bridge is crucial, I think)
* reboot

## Technical details

* System: NixOS: `17.09.1535.1fdca25ee8 (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.15`
* Nixpkgs version: `"17.09.1535.1fdca25ee8"`
* Sandboxing enabled: no (`build-use-sandbox = false`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30225
