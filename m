From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3 improvements
Date: Sun, 06 Jan 2013 08:41:41 +0000
Message-ID: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick guide on gnome3 https://wiki.gnome.org/SysAdminGuide
- GTK3 env vars https://developer.gnome.org/gtk3/stable/gtk-running.html
- Mailing list with important (security) issues for distributors: https://mail.gnome.org/mailman/listinfo/distributor-list

List of issues to be fixed:
- [ ] Documentation for GNOME 3 packaging (see #16285)
- [x] Seahorse crashes when clicking on a private key found from the gnome-shell search. Since 3.12, it does not even show in the applications.
- [ ] Grilo upnp does not show in the totem sidebar [**possibly fixed**]
- [ ] Other browsers installed from nix-env cannot be chosen as default application. [**possibly fixed**]
- [ ] GNOME sometimes loses the background/lock settings [**possibly fixed**]
- [ ] The default background cannot be chosen from the list of possible backgrounds. [**upstream issue**]
- [ ] Icons of user-installed applications via `nix-env` are missing from the gnome-shell activity [**possibly fixed**]
- [x] Cheese is able to show the webcam, but cannot take photos. Something is wrong with gst plugins or such... Maybe relevant: https://bugzilla.redhat.com/show_bug.cgi?id=1227010
- [x] Update gdm to 3.18, there's some wip code for 3.16. Now we're at 3.14.
- [x] Could not compile gtkmm 3.18 with new pangomm for weird c++11/libsigc++ errors.
- [ ] Cannot update profile in gnome-control-center. https://github.com/NixOS/nixpkgs/issues/10025
- [x] There's some bluetooth support, but somehow GNOME cannot find adapters/devices, nothing shows up. See http://lists.usefulinc.com/pipermail/gnome-bluetooth/2016-July/001515.html.

Some journalctl warnings to cleanup:
- [ ] `org.gnome.Calculator.SearchProvider[12182]: Error: ErrorCode.UNKNOWN_VARIABLE` [**possibly fixed**]
- [ ] `org.gnome.Characters.BackgroundService[4183]: (gjs:5031): Gjs-WARNING **: JS ERROR: Error: Requiring GjsPrivate, version none: Typelib file for namespace 'Gtk', version '3.0' not found` [**possibly fixed**]

Missing [core packages](https://download.gnome.org/core/3.18/3.18.0/sources/) left to be packaged:
- [ ] ~~seed~~
- [ ] mousetweaks (see https://github.com/NixOS/nixpkgs/issues/39509)
- [ ] mm-common [**is it needed?**]
- [x] gtkmm

List of [apps](https://download.gnome.org/apps/3.18/3.18.0/sources/) to be packaged:
- [x] gnome-color-manager [**integrated into GNOME Control Center?**]
- ~~gnome-initial-setup~~ (not nixos friendly)
- [x] gnome-sound-recorder [**broken**]
- [x] nemiver
- [x] orca
- [x] rygel
- [x] gnome-tweak-tool

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247
