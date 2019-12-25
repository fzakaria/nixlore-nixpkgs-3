From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Unknown group plugdev" errors from pkgs.libu2f-host
Date: Wed, 25 Dec 2019 03:43:13 +0000
Message-ID: <76482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76482
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I recently noticed errors in logs around a missing `plugdev` group:
```
systemd-udevd[3985]: /nix/store/[...]-udev-rules/70-u2f.rules:20 Unknown group 'plugdev', ignoring
[ ... repeats dozens of times for different lines in 70-u2f.rules ... ]
```
**To Reproduce**
Steps to reproduce the behavior:
1. Add `pkgs.libu2f-host` to `services.udev.packages` on a NixOS system built from a recent commit
2. Follow logs with e.g `journalctl --all -f`

**Expected behavior**

No errors in logs.

**Additional context**

I'm not 100% sure what changed to trigger this error or how to best address it, but the `70-u2f.rules` config file does refer to a `plugdev` group, which commonly is present on other distros:
```
$ cat /nix/store/<...>/70-u2f.rules
[...]
# Yubico YubiKey
KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="1050", ATTRS{idProduct}=="0113|0114|0115|0116|0120|0200|0402|0403|0406|0407|0410", TAG+="uaccess", GROUP="plugdev", MODE="0660"
[... many more 'plugdev' references ... ]
```
The group is indeed not present on my NixOS system:
```
$ cat /etc/group | grep plugdev
$
```
The `70-u2f.rules` udev config seems to be fetched from the [libu2f-host](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libu2f-host/default.nix) package.

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.89, NixOS, 20.03.git.e3951d2 (Markhor)`

 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-19.03.173676.d1dff0bcd9f"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libu2f-host
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76482
