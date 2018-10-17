From: "rokk4" <rokk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: light is not working withough root
Date: Wed, 17 Oct 2018 12:55:28 +0000
Message-ID: <48623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48623
X-GitHub-Login: rokk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Since a few days, around the 14th october, light is not working without root.
Using sudo light -S <value> works fine.
Since #nixos didn't know any further answers, I opened this issue.

### Steps to reproduce
/etc/nixos/configuration.nix
programs.light.enable = true;

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
  nix-info -m

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.13, NixOS, 19.03pre155123.32bcd72bf28 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(rokka): `"nixpkgs-19.03pre151875.7c1b85cf6de"`
 - channels(root): `"nixos-19.03pre155123.32bcd72bf28, nixpkgs-19.03pre154774.cefd0f7e86b"`
 - nixpkgs: `/home/rokka/.nix-defexpr/channels/nixpkgs`
```
```
[rokka@derGeraet:~]$ nixos-option programs.light.enable
Value:
true

Default:
false

Example:


Description:

"Whether to install Light backlight control with setuid wrapper.\n"

Declared by:
  "/home/rokka/.nix-defexpr/channels/nixpkgs/nixos/modules/programs/light.nix"

Defined by:
  "/etc/nixos/configuration.nix"
```
```
[rokka@derGeraet:~]$ nixos-option security.wrappers.light.source
This attribute set contains:
```
Yes, this is the full output of nixos-option security.wrappers.light.source
```
[rokka@derGeraet:~]$ sudo ls /run/wrappers/bin/light
[sudo] password for rokka:
ls: cannot access '/run/wrappers/bin/light': No such file or directory
```
```
[rokka@derGeraet:~]$ ls /run/wrappers/bin/
dbus-daemon-launch-helper       newgidmap       passwd       polkit-agent-helper-1       sudoedit
dbus-daemon-launch-helper.real  newgidmap.real  passwd.real  polkit-agent-helper-1.real  sudoedit.real
fusermount                      newgrp          ping         sg                          sudo.real
fusermount3                     newgrp.real     ping.real    sg.real                     su.real
fusermount3.real                newuidmap       pkexec       su                          unix_chkpwd
fusermount.real                 newuidmap.real  pkexec.real  sudo                        unix_chkpwd.real
```
```
[rokka@derGeraet:~]$ which light
/run/current-system/sw/bin/light
```
```
[rokka@derGeraet:~]$ sudo grep light /run/current-system/activate
[sudo] password for rokka:

```
yes, it has no output at all

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48623
