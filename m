From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: loginctl attach fails with "Could not attach device: Read-only file system" message
Date: Sat, 02 May 2020 12:56:24 +0000
Message-ID: <86581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86581
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A modern way to configure multiseat systems seems to is to use systemd's loginctl.
https://wiki.debian.org/Multi_Seat_Debian_HOWTO

But if I try creating a new seat by attaching a GPU to it, I get an error.

**To Reproduce**
Steps to reproduce the behavior:
Issue following command (I guess any peripherial device present in your `/sys` will go) : 
```
% sudo  loginctl attach seat-right  /sys/devices/pci0000:00/0000:00:02.0/0000:4b:00.0/drm/card0                                   
Could not attach device: Read-only file system
```

**Expected behavior**
A new seat named seat-right should be created, it should be visible with
`loginctl list-seats`

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
I did some quick investivation, traces lead to https://github.com/systemd/systemd/blob/9494b39dac37894628cf5ef405e6bbc18f69bba9/src/login/logind-dbus.c#L1374

Looks like systemd tries to create a custom udev rule on static etc.

**Notify maintainers**
@flokli @andir

**Metadata**
Its basically a nixos-20.03 from channels plus a few additional commits adding some packages on top of it.
```
nix-shell -p nix-info --run "nix-info -m"                                                                                              ~/src/systemd2 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.git.c9d6f28b852 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `""`
 - channels(test): `""`
 - channels(dvyal): `""`
 - nixpkgs: `/home/dvyal/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: systemd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86581
