From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Mon, 14 Dec 2015 20:27:56 +0000
Message-ID: <5071.c164549762@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-164549762
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gpyh Regarding the nixos options, that is exactly what I am/was working on. I have some prototype nixos module code here:
https://github.com/auntieNeo/nixrc/tree/master/services/display
And I have some (pseudo-working) example configuration here:
https://github.com/auntieNeo/nixrc/blob/master/profiles/desktop.nix#L161-L244

Some time after starting working on that prototype, it became apparent that the display manager situation had not yet settled down in Wayland. Most X11-based display managers would either require a shim-script to start Wayland compositor, or we would need to use password-less logins with the compositor provided script (weston-init, etc.). Wayland itself doesn't even actually include the concept of display manager; it's really a function of logind.

The GDM people seem to be the only display manager actively working on this (from what I could find). They have some (possibly out of date) info on how they start a Wayland compositor here:
https://wiki.gnome.org/Initiatives/Wayland/gdm

So last I checked, about 6 months ago, the latest GDM (with GNOME on Wayland support) had not yet hit nixos, but it looks like it's here now.

So GDM looks like the place to start. Now that the semester is over I might have a bit of time to poke around at this. Other display managers might need a shim (and probably a different shim for each compositor) for launching Wayland compositors. A complete split from X11 display managers would be the easiest... but uh, there hasn't been any Wayland display managers until recently. :)

The multiplicity of Display Manager + Window Manager + Desktop Manager + Wayland Compositor is mind numbing, so (as a C++ developer) I've been working on abstraction/polymorphism techniques within nix modules to tackle the situation. So it's basically in the "analysis paralysis" phase until I can both 1.) figure out which compositor combinations are most possible/practical/in-demand to reduce the multiplicity and 2.) improve my nix-foo. **Advice on either of these points is most helpful.**

For now, running the compositor script from the command line (or even as a system service) is pretty easy. It's the login screen and easy configuration that needs to be done.
