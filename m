From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dhcpcd service mysteriously starting after NixOS 19.03 -> 19.09 update
Date: Fri, 01 Nov 2019 11:13:10 +0000
Message-ID: <72416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72416
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After I switched to NixOS 19.09, a dhcpcd systemd unit is started after boot. This causes my internet connection to break down after a few seconds: NetworkManager uses dhclient by default, which seems to clash with the already running dhcpcd, and causes NetworkManager to unset the default gateway after a few seconds of working internet connection.

As a workaround, I can do `systemctl stop dhcpcd`.

**To Reproduce**
Steps to reproduce the behavior:
1. Upgrade from NixOS 19.03 to 19.09, `system.stateVersion = "19.03"`.
2. Observe that `ps -e | grep dhc` returns only `dhclient` before, and
   `dhclient` and `dhcpcd` after.

**Expected behavior**
I want the default gateway to be set correctly and without my interference, because this is necessary for a working internet connection.

**Additional context**
More-or-less the result of `ag network /etc/nixos`:
```nix
networking.hostId = "9d68c72c";
networking.hostName = "nixos-sydney";
networking.firewall.allowedTCPPorts = [ 80 53 143 220 443 993 6697 9418 ];
networking.firewall.allowedTCPPortRanges = [ { from = 6660; to =
networking.firewall.allowedUDPPorts = [ 80 53 143 220 443 993 9418 ];
networking.firewall.enable = true;
networking.networkmanager.enable = true;
# networking.networkmanager.dhcp = "dhcpcd";
```
Repeatedly calling `ip r` directly after connecting to WiFi:
```
$ ip r
default via 192.168.0.1 dev wlp2s0 proto dhcp metric 600
192.168.0.0/24 dev wlp2s0 proto kernel scope link src 192.168.0.140 metric 600
$ ip r
default dev wlp2s0 scope link src 169.254.213.3 metric 302
169.254.0.0/16 dev wlp2s0 scope link src 169.254.213.3 metric 302
192.168.0.0/24 dev wlp2s0 proto kernel scope link src 192.168.0.140 metric 600
$ ip r
192.168.0.0/24 dev wlp2s0 proto kernel scope link src 192.168.0.140 metric 600
```
`journalctl -u NetworkManager` after setting the default gateway using `ip route del default; ip route add default via 192.168.2.1 dev wlp2s0 proto dhcp src 192.168.2.102` (the last command was executed in a different WiFi network than the `ip r` commands, hence the difference in IP adresses):
```
Nov 01 09:15:48 nixos-sydney dhclient[1860]: DHCPREQUEST for 192.168.2.102 on wlp2s0 to 255.255.255.255 port 67
Nov 01 09:15:53 nixos-sydney dhclient[1897]: Can't bind to dhcp address: Address already in use
Nov 01 09:15:53 nixos-sydney dhclient[1897]: Please make sure there is no other dhcp server
Nov 01 09:15:53 nixos-sydney dhclient[1897]: running and that there's no entry for dhcp or
Nov 01 09:15:53 nixos-sydney dhclient[1897]: bootp in /etc/inetd.conf.   Also make sure you
Nov 01 09:15:53 nixos-sydney dhclient[1897]: are not running HP JetAdmin software, which
Nov 01 09:15:53 nixos-sydney dhclient[1897]: includes a bootp server.
Nov 01 09:15:53 nixos-sydney dhclient[1897]:
Nov 01 09:15:53 nixos-sydney dhclient[1897]: If you think you have received this message due to a bug rather
Nov 01 09:15:53 nixos-sydney dhclient[1897]: than a configuration issue please read the section on submitting
Nov 01 09:15:53 nixos-sydney dhclient[1897]: bugs on either our web page at www.isc.org or in the README file
Nov 01 09:15:53 nixos-sydney dhclient[1897]: before submitting a bug.  These pages explain the proper
Nov 01 09:15:53 nixos-sydney dhclient[1897]: process and the information we find helpful for debugging.
Nov 01 09:15:53 nixos-sydney dhclient[1897]:
Nov 01 09:15:53 nixos-sydney dhclient[1897]: exiting.
Nov 01 09:15:54 nixos-sydney dhclient[1860]: DHCPREQUEST for 192.168.2.102 on wlp2s0 to 255.255.255.255 port 67
Nov 01 09:15:54 nixos-sydney dhclient[1860]: DHCPACK of 192.168.2.102 from 192.168.2.1
Nov 01 09:15:54 nixos-sydney dhclient[1860]: bound to 192.168.2.102 -- renewal in 15365125 seconds.
```
Manually setting the default gateway actually provided me with a working internet connection for a few seconds, until the default gateway was unset again.

Using `networking.networkmanager.dhcp = "dhcpcd";`: `journalctl -u NetworkManager`:
```
Nov 01 11:36:44 nixos-sydney NetworkManager[1379]: <warn>  [1572604604.6151] dhcp-init: DHCP client 'dhcpcd' not available
```
Although `ps -e | grep dhc` returns a running `dhcpcd` process.

*Update:* Probably important hardware info: I'm on a MacBookPro9,2. Its hardware configuration contains:
```nix
imports = [ <nixpkgs/nixos/modules/installer/scan/not-detected.nix> ];
boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "firewire_ohci" "usbhid" "sd_mod" "sr_mod" "sdhci_pci" ];
boot.initrd.kernelModules = [ ];
boot.kernelModules = [ "kvm-intel" "wl" ];
boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
```
My iMac11,2 does not show the described problem. Its configuration is more or less the same as the one of my MacBook, except for filesystem stuff and hostname/-id. Its hardware configuration contains:
```nix
imports = [ <nixpkgs/nixos/modules/installer/scan/not-detected.nix> ];
boot.initrd.availableKernelModules = [ "ehci_pci" "ahci" "firewire_ohci" "usb_storage" "usbhid" "sd_mod" "sr_mod" ];
boot.kernelModules = [ "kvm-intel" ];
boot.extraModulePackages = [ ];
```
After upgrading the iMac to 19.09, it too showed a running `dhcpcd` process which was not activated before. **So it seems like the goal here is not to shut down the new `dhcpcd` process, but rather to find out why it causes the internet connection to break down on the MacBook and not on the iMac.**

By the way, before someone told me this problem might not be caused by me overlooking some obvious mistake, I asked this question on [superuser](https://superuser.com/questions/1497338/default-gateway-keeps-being-unset-on-nixos-19-09).

`journalctl` after trying to connect to wifi:
(this is long)
```
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: using IPv4LL address 169.254.167.208
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: adding route to 169.254.0.0/16
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: adding default route
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: pid 0 deleted route to fd91:dab6:a2b2:1::/64
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: pid 0 deleted default route via fe80::7a81:2ff:fe3f:9840
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: fe80::7a81:2ff:fe3f:9840 is unreachable
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: pid 0 deleted address fd91:dab6:a2b2:1:e84d:4eff:feb5:2c97/64
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: adding route to fd91:dab6:a2b2:1::/64
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: if_route (ADD): Permission denied
Nov 02 17:37:04 nixos-sydney wpa_supplicant[1473]: wlp2s0: CTRL-EVENT-DISCONNECTED bssid=78:81:02:3f:98:44 reason=3 locally_generated=1
Nov 02 17:37:04 nixos-sydney wpa_supplicant[1473]: dbus: wpa_dbus_property_changed: no property SessionLength in object /fi/w1/wpa_supplicant1/Interfaces/0
Nov 02 17:37:04 nixos-sydney wpa_supplicant[1473]: nl80211: Was expecting local disconnect but got another disconnect event first
Nov 02 17:37:04 nixos-sydney xsession[1629]: JavaScript error: jar:file:///nix/store/c0cgpjynl785zizybnpfjgk5qamna1if-thunderbird-68.1.1/lib/thunderbird/omni>
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: pid 1389 deleted route to 169.254.0.0/16
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: adding route to 169.254.0.0/16
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: if_route (ADD): Invalid argument
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: pid 1389 deleted default route
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: carrier lost
Nov 02 17:37:04 nixos-sydney kernel: IPv6: ADDRCONF(NETDEV_UP): wlp2s0: link is not ready
Nov 02 17:37:04 nixos-sydney wpa_supplicant[1473]: wlp2s0: CTRL-EVENT-REGDOM-CHANGE init=CORE type=WORLD
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: adding route to fd91:dab6:a2b2:1::/64
Nov 02 17:37:04 nixos-sydney dhcpcd[16248]: wlp2s0: deleting route to fd91:dab6:a2b2:1::/64
Nov 02 17:37:04 nixos-sydney nscd[16306]: 16306 monitored file `/etc/resolv.conf` was written to
Nov 02 17:37:04 nixos-sydney systemd[1]: Stopping Name Service Cache Daemon...
Nov 02 17:37:04 nixos-sydney systemd[1]: nscd.service: Succeeded.
Nov 02 17:37:04 nixos-sydney systemd[1]: Stopped Name Service Cache Daemon.
Nov 02 17:37:04 nixos-sydney systemd[1]: Starting Name Service Cache Daemon...
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 monitoring file `/etc/passwd` (1)
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 monitoring directory `/etc` (2)
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 monitoring file `/etc/group` (3)
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 monitoring directory `/etc` (2)
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 monitoring file `/etc/hosts` (4)
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 monitoring directory `/etc` (2)
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 monitoring file `/etc/resolv.conf` (5)
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 monitoring directory `/etc` (2)
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 monitoring file `/etc/services` (6)
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 monitoring directory `/etc` (2)
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
Nov 02 17:37:04 nixos-sydney nscd[16432]: 16432 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
Nov 02 17:37:04 nixos-sydney systemd[1]: Started Name Service Cache Daemon.
Nov 02 17:37:04 nixos-sydney NetworkManager[1389]: <warn>  [1572712624.8836] sup-iface[0x1e7f0c0,wlp2s0]: connection disconnected (reason -3)
Nov 02 17:37:04 nixos-sydney xsession[1629]: WARNING: No icon found in path: 'nm-no-connection'
Nov 02 17:37:04 nixos-sydney kernel: IPv6: ADDRCONF(NETDEV_UP): wlp2s0: link is not ready
Nov 02 17:37:04 nixos-sydney kernel: ERROR @wl_cfg80211_scan : 
Nov 02 17:37:04 nixos-sydney kernel: WLC_SCAN error (-22)
Nov 02 17:37:04 nixos-sydney wpa_supplicant[1473]: wlp2s0: CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
Nov 02 17:37:05 nixos-sydney nscd[16432]: 16432 monitored file `/etc/resolv.conf` was written to
Nov 02 17:37:05 nixos-sydney systemd[1]: Stopping Name Service Cache Daemon...
Nov 02 17:37:05 nixos-sydney systemd[1]: nscd.service: Succeeded.
Nov 02 17:37:05 nixos-sydney systemd[1]: Stopped Name Service Cache Daemon.
Nov 02 17:37:05 nixos-sydney systemd[1]: Starting Name Service Cache Daemon...
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 monitoring file `/etc/passwd` (1)
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 monitoring directory `/etc` (2)
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 monitoring file `/etc/group` (3)
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 monitoring directory `/etc` (2)
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 monitoring file `/etc/hosts` (4)
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 monitoring directory `/etc` (2)
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 monitoring file `/etc/resolv.conf` (5)
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 monitoring directory `/etc` (2)
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 monitoring file `/etc/services` (6)
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 monitoring directory `/etc` (2)
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
Nov 02 17:37:05 nixos-sydney nscd[16522]: 16522 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
Nov 02 17:37:05 nixos-sydney systemd[1]: Started Name Service Cache Daemon.
Nov 02 17:37:05 nixos-sydney dhcpcd[16248]: wlp2s0: new hardware address: 2c:be:08:f2:1c:c8
Nov 02 17:37:05 nixos-sydney dhcpcd[16248]: wlp2s0: new hardware address: 4a:33:af:1f:e6:b0
Nov 02 17:37:05 nixos-sydney wpa_supplicant[1473]: wlp2s0: CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
Nov 02 17:37:05 nixos-sydney kernel: ERROR @wl_cfg80211_scan : 
Nov 02 17:37:05 nixos-sydney kernel: WLC_SCAN error (-22)
Nov 02 17:37:06 nixos-sydney wpa_supplicant[1473]: wlp2s0: CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
Nov 02 17:37:06 nixos-sydney kernel: ERROR @wl_cfg80211_scan : 
Nov 02 17:37:06 nixos-sydney kernel: WLC_SCAN error (-22)
Nov 02 17:37:07 nixos-sydney wpa_supplicant[1473]: wlp2s0: CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
Nov 02 17:37:07 nixos-sydney kernel: ERROR @wl_cfg80211_scan : 
Nov 02 17:37:07 nixos-sydney kernel: WLC_SCAN error (-22)
Nov 02 17:37:08 nixos-sydney wpa_supplicant[1473]: wlp2s0: CTRL-EVENT-REGDOM-CHANGE init=BEACON_HINT type=UNKNOWN
Nov 02 17:37:12 nixos-sydney wpa_supplicant[1473]: wlp2s0: CTRL-EVENT-REGDOM-CHANGE init=BEACON_HINT type=UNKNOWN
Nov 02 17:37:12 nixos-sydney wpa_supplicant[1473]: wlp2s0: Trying to associate with 78:81:02:3f:98:46 (SSID='EasyBox-220722' freq=5180 MHz)
Nov 02 17:37:12 nixos-sydney wpa_supplicant[1473]: wlp2s0: Associated with 78:81:02:3f:98:46
Nov 02 17:37:12 nixos-sydney wpa_supplicant[1473]: wlp2s0: CTRL-EVENT-SUBNET-STATUS-UPDATE status=0
Nov 02 17:37:12 nixos-sydney wpa_supplicant[1473]: wlp2s0: CTRL-EVENT-REGDOM-CHANGE init=COUNTRY_IE type=COUNTRY alpha2=DE
Nov 02 17:37:12 nixos-sydney wpa_supplicant[1473]: wlp2s0: WPA: Key negotiation completed with 78:81:02:3f:98:46 [PTK=CCMP GTK=TKIP]
Nov 02 17:37:12 nixos-sydney wpa_supplicant[1473]: wlp2s0: CTRL-EVENT-CONNECTED - Connection to 78:81:02:3f:98:46 completed [id=0 id_str=]
Nov 02 17:37:12 nixos-sydney kernel: IPv6: ADDRCONF(NETDEV_CHANGE): wlp2s0: link becomes ready
Nov 02 17:37:12 nixos-sydney wpa_supplicant[1473]: bgscan simple: Failed to enable signal strength monitoring
Nov 02 17:37:12 nixos-sydney dhcpcd[16248]: wlp2s0: carrier acquired
Nov 02 17:37:12 nixos-sydney dhcpcd[16248]: wlp2s0: IAID af:1f:e6:b0
Nov 02 17:37:12 nixos-sydney dhcpcd[16248]: wlp2s0: adding address fe80::4833:afff:fe1f:e6b0
Nov 02 17:37:12 nixos-sydney dhclient[16576]: DHCPREQUEST for 192.168.2.102 on wlp2s0 to 255.255.255.255 port 67
Nov 02 17:37:12 nixos-sydney dhcpcd[16248]: wlp2s0: soliciting an IPv6 router
Nov 02 17:37:12 nixos-sydney dhcpcd[16248]: wlp2s0: soliciting a DHCP lease
Nov 02 17:37:13 nixos-sydney dhcpcd[16248]: wlp2s0: Router Advertisement from fe80::7a81:2ff:fe3f:9840
Nov 02 17:37:13 nixos-sydney dhcpcd[16248]: wlp2s0: adding address fd91:dab6:a2b2:1:4833:afff:fe1f:e6b0/64
Nov 02 17:37:13 nixos-sydney dhcpcd[16248]: wlp2s0: adding route to fd91:dab6:a2b2:1::/64
Nov 02 17:37:13 nixos-sydney dhcpcd[16248]: wlp2s0: requesting DHCPv6 information
Nov 02 17:37:13 nixos-sydney kernel: IPv6: ipv6_create_tempaddr: retry temporary address regeneration
Nov 02 17:37:13 nixos-sydney kernel: IPv6: ipv6_create_tempaddr: retry temporary address regeneration
Nov 02 17:37:13 nixos-sydney dhclient[16613]: Can't bind to dhcp address: Address already in use
Nov 02 17:37:13 nixos-sydney dhclient[16613]: Please make sure there is no other dhcp server
Nov 02 17:37:13 nixos-sydney dhclient[16613]: running and that there's no entry for dhcp or
Nov 02 17:37:13 nixos-sydney dhclient[16613]: bootp in /etc/inetd.conf.   Also make sure you
Nov 02 17:37:13 nixos-sydney dhclient[16613]: are not running HP JetAdmin software, which
Nov 02 17:37:13 nixos-sydney dhclient[16613]: includes a bootp server.
Nov 02 17:37:13 nixos-sydney dhclient[16613]: 
Nov 02 17:37:13 nixos-sydney dhclient[16613]: If you think you have received this message due to a bug rather
Nov 02 17:37:13 nixos-sydney dhclient[16613]: than a configuration issue please read the section on submitting
Nov 02 17:37:13 nixos-sydney dhclient[16613]: bugs on either our web page at www.isc.org or in the README file
Nov 02 17:37:13 nixos-sydney dhclient[16613]: before submitting a bug.  These pages explain the proper
Nov 02 17:37:13 nixos-sydney dhclient[16613]: process and the information we find helpful for debugging.
Nov 02 17:37:13 nixos-sydney dhclient[16613]: 
Nov 02 17:37:13 nixos-sydney dhclient[16613]: exiting.
Nov 02 17:37:13 nixos-sydney dhcpcd[16248]: wlp2s0: adding default route via fe80::7a81:2ff:fe3f:9840
Nov 02 17:37:13 nixos-sydney dhcpcd[16248]: wlp2s0: pid 0 deleted address fd91:dab6:a2b2:1:4833:afff:fe1f:e6b0/64
Nov 02 17:37:13 nixos-sydney dhcpcd[16248]: wlp2s0: deleting default route via fe80::7a81:2ff:fe3f:9840
Nov 02 17:37:13 nixos-sydney dhcpcd[16248]: wlp2s0: adding default route via fe80::7a81:2ff:fe3f:9840
Nov 02 17:37:15 nixos-sydney nscd[16522]: 16522 monitored file `/etc/resolv.conf` was written to
Nov 02 17:37:15 nixos-sydney systemd[1]: Stopping Name Service Cache Daemon...
Nov 02 17:37:15 nixos-sydney systemd[1]: nscd.service: Succeeded.
Nov 02 17:37:15 nixos-sydney systemd[1]: Stopped Name Service Cache Daemon.
Nov 02 17:37:15 nixos-sydney systemd[1]: Starting Name Service Cache Daemon...
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 monitoring file `/etc/passwd` (1)
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 monitoring directory `/etc` (2)
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 monitoring file `/etc/group` (3)
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 monitoring directory `/etc` (2)
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 monitoring file `/etc/hosts` (4)
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 monitoring directory `/etc` (2)
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 monitoring file `/etc/resolv.conf` (5)
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 monitoring directory `/etc` (2)
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 monitoring file `/etc/services` (6)
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 monitoring directory `/etc` (2)
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
Nov 02 17:37:15 nixos-sydney nscd[16663]: 16663 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
Nov 02 17:37:15 nixos-sydney systemd[1]: Started Name Service Cache Daemon.
Nov 02 17:37:17 nixos-sydney dhclient[16576]: DHCPREQUEST for 192.168.2.102 on wlp2s0 to 255.255.255.255 port 67
Nov 02 17:37:17 nixos-sydney dhclient[16576]: DHCPACK of 192.168.2.102 from 192.168.2.1
Nov 02 17:37:17 nixos-sydney dhclient[16576]: bound to 192.168.2.102 -- renewal in 12179557 seconds.
Nov 02 17:37:17 nixos-sydney xsession[1629]: WARNING: No icon found in path: 'nm-signal-75'
Nov 02 17:37:17 nixos-sydney nscd[16663]: 16663 monitored file `/etc/resolv.conf` was written to
Nov 02 17:37:17 nixos-sydney systemd[1]: Stopping Name Service Cache Daemon...
Nov 02 17:37:17 nixos-sydney systemd[1]: nscd.service: Succeeded.
Nov 02 17:37:17 nixos-sydney systemd[1]: Stopped Name Service Cache Daemon.
Nov 02 17:37:17 nixos-sydney systemd[1]: Starting Name Service Cache Daemon...
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 monitoring file `/etc/passwd` (1)
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 monitoring directory `/etc` (2)
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 monitoring file `/etc/group` (3)
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 monitoring directory `/etc` (2)
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 monitoring file `/etc/hosts` (4)
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 monitoring directory `/etc` (2)
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 monitoring file `/etc/resolv.conf` (5)
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 monitoring directory `/etc` (2)
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 monitoring file `/etc/services` (6)
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 monitoring directory `/etc` (2)
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
Nov 02 17:37:17 nixos-sydney nscd[16730]: 16730 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
Nov 02 17:37:17 nixos-sydney systemd[1]: Started Name Service Cache Daemon.
Nov 02 17:37:17 nixos-sydney dhcpcd[16248]: wlp2s0: probing for an IPv4LL address
Nov 02 17:37:22 nixos-sydney dhcpcd[16248]: wlp2s0: using IPv4LL address 169.254.167.208
Nov 02 17:37:22 nixos-sydney dhcpcd[16248]: wlp2s0: adding route to 169.254.0.0/16
Nov 02 17:37:22 nixos-sydney dhcpcd[16248]: wlp2s0: adding default route
Nov 02 17:37:23 nixos-sydney dhcpcd[16248]: wlp2s0: failed to request information
Nov 02 17:37:29 nixos-sydney dhcpcd[16248]: wlp2s0: hardware address 2c:be:08:f2:1c:c8 claims 169.254.167.208
Nov 02 17:37:30 nixos-sydney dhcpcd[16248]: wlp2s0: hardware address 2c:be:08:f2:1c:c8 claims 169.254.167.208
Nov 02 17:37:30 nixos-sydney dhcpcd[16248]: wlp2s0: 10 second defence failed for 169.254.167.208
Nov 02 17:37:30 nixos-sydney dhcpcd[16248]: wlp2s0: deleting route to 169.254.0.0/16
Nov 02 17:37:30 nixos-sydney dhcpcd[16248]: wlp2s0: deleting default route
Nov 02 17:37:30 nixos-sydney dhcpcd[16248]: wlp2s0: probing for an IPv4LL address
Nov 02 17:37:34 nixos-sydney dhcpcd[16248]: wlp2s0: using IPv4LL address 169.254.167.208
Nov 02 17:37:34 nixos-sydney dhcpcd[16248]: wlp2s0: adding route to 169.254.0.0/16
Nov 02 17:37:34 nixos-sydney dhcpcd[16248]: wlp2s0: adding default route
Nov 02 17:37:35 nixos-sydney dhcpcd[16248]: wlp2s0: hardware address 2c:be:08:f2:1c:c8 claims 169.254.167.208
Nov 02 17:37:36 nixos-sydney nscd[16730]: 16730 checking for monitored file `/etc/netgroup': No such file or directory
Nov 02 17:37:39 nixos-sydney dhcpcd[16248]: wlp2s0: hardware address 2c:be:08:f2:1c:c8 claims 169.254.167.208
Nov 02 17:37:39 nixos-sydney dhcpcd[16248]: wlp2s0: 10 second defence failed for 169.254.167.208
Nov 02 17:37:39 nixos-sydney dhcpcd[16248]: wlp2s0: deleting route to 169.254.0.0/16
Nov 02 17:37:39 nixos-sydney dhcpcd[16248]: wlp2s0: deleting default route
Nov 02 17:37:39 nixos-sydney dhcpcd[16248]: wlp2s0: probing for an IPv4LL address
Nov 02 17:37:43 nixos-sydney dhcpcd[16248]: wlp2s0: using IPv4LL address 169.254.167.208
Nov 02 17:37:43 nixos-sydney dhcpcd[16248]: wlp2s0: adding route to 169.254.0.0/16
Nov 02 17:37:43 nixos-sydney dhcpcd[16248]: wlp2s0: adding default route
Nov 02 17:37:44 nixos-sydney dhcpcd[16248]: wlp2s0: hardware address 2c:be:08:f2:1c:c8 claims 169.254.167.208
Nov 02 17:37:44 nixos-sydney dhcpcd[16248]: wlp2s0: hardware address 2c:be:08:f2:1c:c8 claims 169.254.167.208
Nov 02 17:37:44 nixos-sydney dhcpcd[16248]: wlp2s0: 10 second defence failed for 169.254.167.208
Nov 02 17:37:44 nixos-sydney dhcpcd[16248]: wlp2s0: deleting route to 169.254.0.0/16
Nov 02 17:37:44 nixos-sydney dhcpcd[16248]: wlp2s0: deleting default route
Nov 02 17:37:44 nixos-sydney dhcpcd[16248]: wlp2s0: probing for an IPv4LL address
Nov 02 17:37:49 nixos-sydney dhcpcd[16248]: wlp2s0: using IPv4LL address 169.254.167.208
Nov 02 17:37:49 nixos-sydney dhcpcd[16248]: wlp2s0: adding route to 169.254.0.0/16
Nov 02 17:37:49 nixos-sydney dhcpcd[16248]: wlp2s0: adding default route
Nov 02 17:37:50 nixos-sydney dhcpcd[16248]: wlp2s0: hardware address 2c:be:08:f2:1c:c8 claims 169.254.167.208
Nov 02 17:37:51 nixos-sydney dhcpcd[16248]: wlp2s0: hardware address 2c:be:08:f2:1c:c8 claims 169.254.167.208
Nov 02 17:37:51 nixos-sydney dhcpcd[16248]: wlp2s0: 10 second defence failed for 169.254.167.208
Nov 02 17:37:51 nixos-sydney dhcpcd[16248]: wlp2s0: deleting route to 169.254.0.0/16
Nov 02 17:37:51 nixos-sydney dhcpcd[16248]: wlp2s0: deleting default route
Nov 02 17:37:51 nixos-sydney dhcpcd[16248]: wlp2s0: probing for an IPv4LL address
Nov 02 17:37:57 nixos-sydney dhcpcd[16248]: wlp2s0: using IPv4LL address 169.254.167.208
Nov 02 17:37:57 nixos-sydney dhcpcd[16248]: wlp2s0: adding route to 169.254.0.0/16
Nov 02 17:37:57 nixos-sydney dhcpcd[16248]: wlp2s0: adding default route
Nov 02 17:37:57 nixos-sydney dhcpcd[16248]: wlp2s0: hardware address 2c:be:08:f2:1c:c8 claims 169.254.167.208
Nov 02 17:37:59 nixos-sydney dhcpcd[16248]: wlp2s0: hardware address 2c:be:08:f2:1c:c8 claims 169.254.167.208
Nov 02 17:37:59 nixos-sydney dhcpcd[16248]: wlp2s0: 10 second defence failed for 169.254.167.208
Nov 02 17:37:59 nixos-sydney dhcpcd[16248]: wlp2s0: deleting route to 169.254.0.0/16
Nov 02 17:37:59 nixos-sydney dhcpcd[16248]: wlp2s0: deleting default route
Nov 02 17:37:59 nixos-sydney dhcpcd[16248]: wlp2s0: probing for an IPv4LL address
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.976.c75de8bc12c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.976.c75de8bc12c, nixos-unstable-20.03pre199897.471869c9185"`
 - channels(gwen): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
module:
  networking.networkmanager
  networking.dhcpcd
```
(Thank you @lheckemann for your quick reply!)
/cc @lheckemann

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72416
