From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] pantheon: init at 5.0
Date: Wed, 17 Oct 2018 18:44:57 +0000
Message-ID: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description of Change
Add the elementary/pantheon desktop to NixOS!

#### Notes
- ~~I didn't add the things to, idk, `release-combined.nix` because I'm not familiar with that.~~
- ~~I should probably move https://github.com/NixOS/nixpkgs/pull/43133 here because I did it separately for some reason~~

#### Things Done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s) 
  - [x] NixOS
- [x] Tested via one or more NixOS tests 
  - [x] elementary
- [x] Tested on Physical Machines
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

#### How To Test

There's https://elementary.cachix.org which can be used as a binary cache.
The packages are built directly off of this branch.

##### configuration.nix

```nix
services.xserver.enable = true;
services.xserver.desktopManager.elementary.enable = true;
services.xserver.desktopManager.default = "pantheon";
services.xserver.displayManager.lightdm.enable = true;
services.xserver.displayManager.lightdm.greeters.elementary.enable = true;
```

We have to set `services.xserver.desktopManager.default = "pantheon";` because sessions from `extraSessionFilePackages` aren't picked automatically as the default session.

Possible solutions were discussed around here https://github.com/NixOS/nixpkgs/pull/43992#commitcomment-30087235.

##### In a VM
Ignore these errors as I can't reproduce them while on a physical machine.
Bluetooth error is pretty expected also.

```
** (io.elementary.switchboard:1744): CRITICAL **: 21:39:27.969: Manager.vala:64: Error calling StartServiceByName for org.bluez: GDBus.Error:org.freedesktop.DBus.Error.TimedOut: Failed to activate service 'org.bluez': timed out (service_start_timeout=25000ms)

Could't connect to accessibility bus: Failed to connect to socket /tmp/dbus-nF2hddXdYT: Connection refused
```

##### On a Physical Machine
Make sure that the home directory doesn't have any `.gtkrc*` or `.dmrc` lying around. 

If you have a last saved session or something it won't go into the elementary session.
Running this fixed that for me:
```
dbus-send --system --type=method_call --print-reply --dest=org.freedesktop.Accounts /org/freedesktop/Accounts/User1000 org.freedesktop.Accounts.User.SetXSession string:pantheon
```
Where `User1000` is `User` and the uid of the user.

---

#### Current Issues
~1. There's no system sounds using `elementary-sound-theme`~

~Needs a [`sounds`](https://www.freedesktop.org/wiki/Specifications/sound-theme-spec) module mentioned in https://github.com/NixOS/nixpkgs/issues/47173~

2. `elementary-greeter` doesn't have a panel with indicators from [`wingpanel`](https://github.com/elementary/greeter/blob/25aeaf6870a29bd52c622ffc2f7b7f8e3ff3e663/src/PantheonGreeter.vala#L90)

No idea on this one.

3. glib setup hook doesn't move networkmanagerapplet schemas

See: https://github.com/NixOS/nixpkgs/issues/45043

This causes connection from `wingpanel-indicator-network` to be impossible.

I'm currently doing this horrible ["workaround" ](https://github.com/worldofpeace/nixpkgs/blob/ede0f29f2633ea3753579661eb1b0c8fd4f78bc0/nixos/modules/services/x11/desktop-managers/elementary.nix#L121).

~4. `elementary-greeter` can appear really weird on displays less than 1920x1080 and maybe above~

~Clearly evident in a screenshot:~

~![lightdm](https://user-images.githubusercontent.com/28888242/47106069-3212e980-d235-11e8-8e61-67040b51ead9.png)~
    
~Also note on certain displays that meet that criteria, the font looks awful.~

5. `switchboard-plug-onlineaccounts` isn't functional

[Here's the output of authentication on NixOS and elementary.](https://gist.github.com/worldofpeace/0cfeb8249cac049e1b42c1eec1b93843)

Also it requests to enter a password for `Default Keyring`. 
It probably shouldn't.

~~6. `switchboard-plug-pantheon-shell` can't enumerate system wallpapers directory~~

~~Upstream Issue: https://github.com/elementary/switchboard-plug-pantheon-shell/issues/151~~

7. after locking desktop (or after first login) cursor theme is switched to adwaita

8. `switchboard-plug-print` always requests some sort of authentication

9. enabling both `elementary` and `gnome3` isn't possible

Build fails with:

```
error: The unique option `networking.networkmanager.basePackages.modemmanager' is defined multiple times, in `nixos/modules/services/x11/desktop-managers/elementary.nix' and `nixos/modules/services/x11/desktop-managers/gnome3.nix'.
```

---

#### Notable Compromises

###### gnome3.mutter328
We have to keep mutter 3.28 around for elementary's gala and greeter until they get around to adapting to all the API breaking changes in libmutter-3.

- [a detailed explanation from elementary fedora packager decathorpe](https://decathorpe.com/2018/09/04/call-for-help-pantheon-on-fedora-29.html)
- Upstream Issues
  - https://github.com/elementary/gala/issues/303
  - https://github.com/elementary/greeter/issues/120

###### patched gnome-settings-daemon

> In order for light-locker to kick in, we have to control certain DPMS settings ourselves that are otherwise managed by G-S-D yet ignored by  light-locker. This requires a helper package and a patched G-S-D. 

Don't really have much of choice here based off of this comment here https://github.com/elementary/greeter/issues/92#issuecomment-376215614

---

#### Unpackaged Software

They remain as such because they're non-functional, problematic, or untested on distros other than Ubuntu.

##### List of programs and upstream issues
- `switchboard-plug-locale`
  - https://github.com/elementary/switchboard-plug-locale/issues/76
- `switchboard-plug-useraccounts`
  - https://github.com/elementary/switchboard-plug-useraccounts/issues/92
  - https://github.com/elementary/switchboard-plug-useraccounts/issues/91
- `switchboard-plug-parental-controls`
- `mail`
  - https://github.com/elementary/mail/issues/8

Though `switchboard-plug-useraccounts` isn't really useful on NixOS for obvious reasons :smile:


#### Thank you @jtojnar so much for all the guidance! :fireworks: :fireworks: :fireworks:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48637
base-commit: 68d09065efd8058b1a3f440eae154e3095e6dc26
