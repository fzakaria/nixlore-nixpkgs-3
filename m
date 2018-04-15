From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: network-manager-applet does not prompt for wifi passphrase when selecting a new network
Date: Sun, 15 Apr 2018 15:22:11 +0000
Message-ID: <38967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38967
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`networkmanagerapplet` (a.k.a. `nm-applet`) does not prompt for wifi passphrase when selecting a new network.

The problem can be circumvented by with `services.gnome3.gnome-keyring.enable = true;` or by using `nmtui` instead of `nm-applet`.

This started happening with 8dc518c2dfb58e986d5ea2ddc5a630862725276f which removed the dependency of `nm-applet` on `gnome3.libgnome-keyring` (among other things).

@jtojnar made two good points:
1. nm-applet can used other keyrings (https://github.com/NixOS/nixpkgs/commit/8dc518c2dfb58e986d5ea2ddc5a630862725276f#r28366386)
2. the fact that nm-applet silently fails when no keyring is available is an upstream bug (https://github.com/NixOS/nixpkgs/commit/8dc518c2dfb58e986d5ea2ddc5a630862725276f#r28369001)

I commented on the upstream bug: https://bugzilla.gnome.org/show_bug.cgi?id=750290#c3 but that bug has been open for 3 years now, so not holding my breath.

From the user's perspective, this is a pretty big regression: Consider the case of a user using the XFCE desktop manager, or `nm-applet` with i3. When upgrading from 17.09 to 18.03, this user will no longer be able to punch in wifi passphrases when s/he join new networks.

Unless someone has a better idea, I'd suggest adding back the dependency of on `gnome3.libgnome-keyring` in `networkmanagerapplet` (and/or any other dependency that's required to fix this issue).

Cc @jtojnar (and @volth / @yegortimoshenko who seem to be doing lots of XFCE work)

### Steps to reproduce

1. Install NixOS 18.03 or unstable with XFCE desktop manager.
2. Attempt to join a new Wifi network secured by a PSK
3. The popup window prompting for the key never appears

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38967
