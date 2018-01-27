From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.vswitches option does not work
Date: Sat, 27 Jan 2018 17:54:15 +0000
Message-ID: <34336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34336
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using `networking.vswitches` configuration keys, system fails to reliably bring up the switch.

Logs show that the down script is executed just after the up script because de underlying device is down `vsint-netdev.service: Unit is bound to inactive unit sys-subsystem-net-devices-vsint.device. Stopping, too.`:

> Feb 02 18:15:45 nixos systemd[1]: Starting Open vSwitch Interface vsint...
> Feb 02 18:15:45 nixos vsint-netdev-start[27533]: Removing old Open vSwitch vsint...
> Feb 02 18:15:45 nixos vsint-netdev-start[27533]: Adding Open vSwitch vsint...
> Feb 02 18:15:45 nixos ovs-vsctl[27534]: ovs|00001|vsctl|INFO|Called as ovs-vsctl -- add-br vsint -- add-port vsint LAN --
> Feb 02 18:15:45 nixos vsint-netdev-start[27533]: Adding OpenFlow rules for Open vSwitch vsint...
> Feb 02 18:15:45 nixos systemd[1]: Started Open vSwitch Interface vsint.
> Feb 02 18:15:45 nixos systemd[1]: vsint-netdev.service: Unit is bound to inactive unit sys-subsystem-net-devices-vsint.device. Stopping
> Feb 02 18:15:45 nixos systemd[1]: Stopping Open vSwitch Interface vsint...
> Feb 02 18:15:45 nixos ovs-vsctl[27550]: ovs|00001|vsctl|INFO|Called as ovs-vsctl --if-exists del-br vsint
> Feb 02 18:15:45 nixos systemd[1]: Stopped Open vSwitch Interface vsint.

If it is of any relevance, I was working with renamed interfaces (using udev), inside a Virtualbox VM:
```
services.udev.extraRules= ''
  KERNEL=="eth*", ATTR{address}=="xx:xx:xx:xx:xx:xx", NAME="LAN"
''
```

Removing the `sys-subsystem-net-devices-vsint.device` dependency from `BindsTo=` seems to restore normal behaviour (although we loose unit shutdown when the device is disabled). Since the down script is basically deleting the device (maybe test this regarding flows), this dependency might not be necessary.

I have the VM close by and can perform tests easily.
Thank you for your help
### Steps to reproduce

1. Configure openvswitch bridge:
``
  networking.vswitches = { 
    vsint = { 
      interfaces=["LAN"];
    };
  };  
``
2. Rebuild system `nixos-rebuild switch`
3. Run `ovs-vsctl show`, no (v)switch appears
4. Reboot does not fix the problem

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.65, NixOS, 17.09.2253.559ebb7ed02 (Hummingbird)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2253.559ebb7ed02"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34336
