From: "boogewooge" <boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: USB controller not detected
Date: Mon, 16 Dec 2019 17:26:25 +0000
Message-ID: <75774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75774
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running the dolphin emulator (package dolphinEmu), a usb controller formerly working without issue isn't detected anymore.

**To Reproduce**
Steps to reproduce the behavior:
1. install `dolphinEmu` package
2. add udev rules (see below)
3. connect usb gamecube controller adapter (for wiiU)
4. run `dolphin-emu`
5. under options -> controller settings, check if controller is detected

**Expected behavior**
It should be detected. It does this on 19.03 without any issues.

**Additional context**
udev rules to add:
```
udev = {
      extraRules = ''
        SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="057e", ATTRS{idProduct}=="0337", MODE="0666";
      '';
};
```

output of `udevadm monitor` while disconnecting and reconnecting the controller on both versions:
19.03: https://hastebin.com/dogoroloqa.log
19.09: https://hastebin.com/xujekivazo.log
(the relevant parts seem identical. what if not udev could play a role here?)


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.89, NixOS, 19.09.1590.d85e435b7bd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(boogie): `""`
 - channels(root): `"nixos-19.09.1590.d85e435b7bd, nixos-unstable-20.03pre200231.7827d3f4497, nixos1609-16.09.1943.25f4906da6, nixos1903-19.03.173651.ca6b6595392, nixos1909-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dolphinEmu, udev?
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75774
