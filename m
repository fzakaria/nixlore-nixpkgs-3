From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.vlans fails to bring up interfaces at boot (RTNETLINK answers: Network is down)
Date: Sun, 27 Aug 2017 20:14:15 +0000
Message-ID: <28620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28620
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
VLAN interfaces created by networking.vlans no longer works properly after a reboot. The VLAN interface service fails with the error "RTNETLINK answers: Network is down". This is a regression from NixOS 17.03. I don't know when this functionality broke.

### Steps to reproduce
The following was reproduced in a VM with a single interface named "ens32".
The same issue is present on different hardware.

Added to configuration.nix:
```
  networking = {
    vlans = {
      testvlan = { id = 10; interface = "ens32"; };
    };
  };
```
When switching to this config, the interface "testvlan" comes up.

After rebooting the interface is not created (when it should be):
```
root@nixos> ip link
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: ens32: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP mode DEFAULT group default qlen 1000
    link/ether 00:0c:29:7e:b7:7f brd ff:ff:ff:ff:ff:ff

root@nixos> systemctl status testvlan-netdev.service
● testvlan-netdev.service - Vlan Interface testvlan
   Loaded: loaded (/nix/store/hkwsjqpdcwzwr6y0kljjafw3cmalcnw3-unit-testvlan-netdev.service/testvlan-netdev.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sun 2017-08-27 20:35:06 CEST; 33min ago
  Process: 963 ExecStopPost=/nix/store/lmbchj0zb85s7gbwr8dlkwqr75pgmajf-unit-script/bin/testvlan-netdev-post-stop (code=exited, status=0/SUCCESS)
  Process: 930 ExecStart=/nix/store/cj7d103w98rp3gws07swkmmm34dmk8s3-unit-script/bin/testvlan-netdev-start (code=exited, status=2)
 Main PID: 930 (code=exited, status=2)

Aug 27 20:35:06 nixos systemd[1]: Starting Vlan Interface testvlan...
Aug 27 20:35:06 nixos testvlan-netdev-start[930]: RTNETLINK answers: Network is down
Aug 27 20:35:06 nixos systemd[1]: testvlan-netdev.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 27 20:35:06 nixos systemd[1]: Failed to start Vlan Interface testvlan.
Aug 27 20:35:06 nixos systemd[1]: testvlan-netdev.service: Unit entered failed state.
Aug 27 20:35:06 nixos systemd[1]: testvlan-netdev.service: Failed with result 'exit-code'.

root@nixos> journalctl -b | grep -i vlan                                                                                                                           ~
Aug 27 20:35:03 nixos systemd[1]: testvlan-netdev.service: Dependency Before=sys-subsystem-net-devices-testvlan.device ignored (.device units cannot be delayed)
Aug 27 20:35:06 nixos systemd[1]: Starting Vlan Interface testvlan...
Aug 27 20:35:06 nixos kernel: 8021q: 802.1Q VLAN Support v1.8
Aug 27 20:35:06 nixos testvlan-netdev-start[930]: RTNETLINK answers: Network is down
Aug 27 20:35:06 nixos systemd[1]: testvlan-netdev.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 27 20:35:06 nixos systemd[1]: Failed to start Vlan Interface testvlan.
Aug 27 20:35:06 nixos systemd[1]: testvlan-netdev.service: Unit entered failed state.
Aug 27 20:35:06 nixos systemd[1]: testvlan-netdev.service: Failed with result 'exit-code'.
Aug 27 20:35:06 nixos kernel: 8021q: adding VLAN 0 to HW filter on device ens32
```
Starting the service manually after having booted gets the interface up.
```
root@nixos> systemctl start testvlan-netdev.service

root@nixos> systemctl status testvlan-netdev.service
● testvlan-netdev.service - Vlan Interface testvlan
   Loaded: loaded (/nix/store/hkwsjqpdcwzwr6y0kljjafw3cmalcnw3-unit-testvlan-netdev.service/testvlan-netdev.service; enabled; vendor preset: enabled)
   Active: active (exited) since Sun 2017-08-27 22:03:29 CEST; 15s ago
  Process: 963 ExecStopPost=/nix/store/lmbchj0zb85s7gbwr8dlkwqr75pgmajf-unit-script/bin/testvlan-netdev-post-stop (code=exited, status=0/SUCCESS)
  Process: 5038 ExecStart=/nix/store/cj7d103w98rp3gws07swkmmm34dmk8s3-unit-script/bin/testvlan-netdev-start (code=exited, status=0/SUCCESS)
 Main PID: 5038 (code=exited, status=0/SUCCESS)

Aug 27 22:03:29 nixos systemd[1]: Starting Vlan Interface testvlan...
Aug 27 22:03:29 nixos systemd[1]: Started Vlan Interface testvlan.

root@nixos> ip link
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: ens32: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP mode DEFAULT group default qlen 1000
    link/ether 00:0c:29:7e:b7:7f brd ff:ff:ff:ff:ff:ff
4: testvlan@ens32: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP mode DEFAULT group default qlen 1000
    link/ether 00:0c:29:7e:b7:7f brd ff:ff:ff:ff:ff:ff
```
## Technical details
* System: 17.09pre113138.96457d26dd
* Nix version: 1.11.13
* Nixpkgs version: 17.09pre113138.96457d26dd
* Sandboxing enabled: Yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28620
