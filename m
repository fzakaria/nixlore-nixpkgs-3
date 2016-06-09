From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hostapd service, degrated systemd dependencies
Date: Thu, 09 Jun 2016 13:41:55 +0000
Message-ID: <16090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16090
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nixos-version: 16.03.714.69420c5 (Emu)

in `nixos/modules/services/networking/hostapd.nix` we have this code:

```
  systemd.services.hostapd =
      { description = "hostapd wireless AP";

        path = [ pkgs.hostapd ];
        wantedBy = [ "network.target" ];

        after = [ "${cfg.interface}-cfg.service" "nat.service" "bind.service" "dhcpd.service"];

        serviceConfig =
          { ExecStart = "${pkgs.hostapd}/bin/hostapd ${configFile}";
            Restart = "always";
          };
      };
```

when using this with the configuration below:

```

  services.hostapd = {
    enable = true;
    wpaPassphrase = pw.wpaPassphrase;
    interface = "wlp4s0";
    ssid="flux";
  };

```

we will see this in the boot log:
# boot log

```
[  OK  ] Started NTP Daemon.
[  OK  ] Started CPU Frequency Governor Setup.
[  OK  ] Started Kernel Auditing.
[  OK  ] Found device I210 Gigabit Network Connection.
[  OK  ] Started Name Service Cache Daemon.
[  OK  ] Started SSH Daemon.
[  OK  ] Reached target User and Group Name Lookups.
         Starting Permit User Sessions...
         Starting Login Service...
[  OK  ] Reached target Host and Network Name Lookups.
[  OK  ] Reached target Local File Systems.
         Starting Create Volatile Files and Directories...
[  OK  ] Started Permit User Sessions.
[  OK  ] Started Create Volatile Files and Directories.
[  OK  ] Stopped hostapd wireless AP.
[  OK  ] Started hostapd wireless AP.
[  OK  ] Started D-Bus System Message Bus.
[  OK  ] Started Serial Getty on ttyS0.
[  OK  ] Started Getty on tty1.
[  OK  ] Reached target Login Prompts.
[  OK  ] Started Login Service.
[  OK  ] Started Firewall.
[  OK  ] Stopped hostapd wireless AP.
[  OK  ] Started hostapd wireless AP.
[  OK  ] Reached target Network (Pre).
[  OK  ] Stopped hostapd wireless AP.
[  OK  ] Started hostapd wireless AP.
[  OK  ] Found device QCA986x/988x 802.11ac Wireless Network Adapter.
         Starting Bridge Interface br0...
[  OK  ] Stopped hostapd wireless AP.
[  OK  ] Started hostapd wireless AP.
[FAILED] Failed to start Bridge Interface br0.
See 'systemctl status br0-netdev.service' for details.
[  OK  ] Stopped hostapd wireless AP.
[FAILED] Failed to start hostapd wireless AP.
See 'systemctl status hostapd.service' for details.
[  OK  ] Reached target All Network Interfaces.
         Starting Networking Setup...
         Starting DHCP Client...
[  OK  ] Started Networking Setup.
         Starting Extra networking commands....
[  OK  ] Started Extra networking commands..
[  OK  ] Started DHCP Client.
[  OK  ] Reached target Network.
[  OK  ] Reached target Multi-User System.

```
# fix

@clever suggested to use:
`systemd.services.hostapd.after = [ "sys-subsystem-net-devices-wlp4s0.device" "nat.service" "bind.service" "dhcpd.service" ];` in the configuration.nix

this makes it work! we have to replace:
`"${cfg.interface}-cfg.service"`
by
`sys-subsystem-net-devices-${cfg.interface}.device`

**note:** there is no `${cfg.interface}-cfg.service` on my system by looking at `systemctl`'s output. instead i see `sys-subsystem-net-devices-${cfg.interface}.device` which should be the dependency we want instead. guess: this was probably renamed at some point or something.

shall i crate a PR for this fix?

@edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16090
