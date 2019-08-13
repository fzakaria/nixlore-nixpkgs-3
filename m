From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System-wide gsettings override do not work in gnome3
Date: Tue, 13 Aug 2019 06:47:34 +0000
Message-ID: <66554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66554
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I just installed nixos unstable in a virtual machine and I was fiddling with configuration.nix
And whenever I try to set
`services.xserver.desktopManager.gnome3.extraGSettingsOverrides` values they do not get applied at all

**To Reproduce**
Steps to reproduce the behavior:
0. Get the value of `gsettings get org.gnome.desktop.input-source sources` to compare it to the updated one later.
1. Add the following to configuration.nix
```
services.xserver.desktopManager.gnome3.extraGSettingsOverrides = ''
  [org.gnome.desktop.input-source]
  sources=[('xkb','es'), ('xkb', 'ro')]
'';
```
2. `nixos-rebuild switch`
3. Notice that the value of `gsettings get org.gnome.desktop.input-source sources` is the same as before

**Expected behavior**
gsettings value to change for the entire system.

**Additional context**
I am trying to make available multiple keyboard layouts within gnome for the entire system.

Running `gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'es'), ('xkb', 'ro')]"` manually as the user i logged in in gnome3 works fine.
When running the same command as root user I get the following error:
`(process:10981): dconf-WARNING **: 08:46:30.177: failed to commit changes to dconf: Error spawning command line “dbus-launch --autolaunch=a76d5ca823e24f30b8988dd6683568bb --binary-syntax --close-stderr”: Child process exited with code 1`
When I run the same command as root user over ssh it succeds.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.66, NixOS, 19.09pre188498.4557b9f1f50 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66554
