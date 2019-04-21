From: "musq" <musq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Could not connect to wpa_supplicant: (nil) - re-trying
Date: Sun, 21 Apr 2019 13:38:42 +0000
Message-ID: <59959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59959
X-GitHub-Login: musq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As pointed by #1204, the `wpa_cli` gives the following error when installing NixOS from LiveCD

`Could not connect to wpa_supplicant: (nil) - re-trying`

## Steps to reproduce

There are 3 scenarios:

### cli installer
1. Boot up the live CD 19.03
1. Run `wpa_cli` on the prompt from root user
1. Get error. Wifi doesn't work

### gui installer
1. Boot up the live CD 19.03
1. Run `systemctl start display-manager` to start KDE
1. Configure Wifi from the UI
1. Wifi works

### nixos configuration
1. Reboot on successfully installing nixos using the gui installer
1. Make sure to keep `networking.wireless.enable = true;` in `/etc/nixos/configuration.nix`
1. Run `wpa_cli` on the prompt from root user
1. Get error. Wifi doesn't work

Note that in both the cases (cli installer & nixos configuration), I've put the following in `/etc/wpa_supplicant.conf`
```
ctrl_interface=/run/wpa_supplicant
ctrl_interface_group=wheel
```

Running `strace wpa_cli` gives the following error

```
openat(AT_FDCWD, "/var/run/wpa_supplicant", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
```

## Technical details

Live CD: `https://releases.nixos.org/nixos/19.03/nixos-19.03.172306.73c885246fc/nixos-graphical-19.03.172306.73c885246fc-x86_64-linux.iso`
Laptop - `Asus Zenbook 430ua`
System: `x86_64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59959
