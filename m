From: "acrylix" <acrylix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: override systemd unit file execstart for bluetooth
Date: Sun, 23 Jun 2019 21:20:31 +0000
Message-ID: <63703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63703
X-GitHub-Login: acrylix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

hello, I'm trying to disable a bluez plugin by appending an extra option for the execStart command for `bluetooth.service`, what would be correct way to do this?

I've tried something along the lines of:

```
  systemd.user.services.bluetooth = {
      description = "Bluetooth Service";
      serviceConfig = {
        Type = "dbus";
        BusName = "org.bluez";
        ExecStart = "${pkgs.bluez}/libexec/bluetooth/bluetoothd --noplugin=avrcp";
      };
      wantedBy = [ "bluetooth.target" ];
  };
```

but after a rebuild & restart, content of `/etc/systemd/system/bluetooth.service` still stayed the same.

on non-nix systems I am able to do this via `systemctl edit --full bluetooth.service` and edit the unit files directly, 

any examples is appreciated!

## Technical details

```
- system: `"x86_64-linux"`
 - host os: `Linux 5.1.11, NixOS, 19.09pre183392.83ba5afcc96 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(michael): `"home-manager"`
 - channels(root): `"nixos-19.09pre183392.83ba5afcc96, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63703
