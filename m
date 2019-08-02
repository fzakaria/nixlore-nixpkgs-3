From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox tries to set itself as a default browser on every run
Date: Fri, 02 Aug 2019 13:00:41 +0000
Message-ID: <65679.c517691165@nixpkgs.nixlore.dev>
In-Reply-To: <65679@nixpkgs.nixlore.dev>
References: <65679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65679#issuecomment-517691165
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that's quite it. There seems to be a fundamental confusion; the [flatpak docs say](http://docs.flatpak.org/en/latest/desktop-integration.html#portals) that:
> Portals are the framework for securely accessing resources from outside an application sandbox.

But of course you don't need to be running in a sandbox to use the functionality they provide. Yet firefox is using the presence of `GTK_USE_PORTAL` to determine if the application is running in a flatpak container. This isn't going to work if people use portals for other reasons.

What they _should_ be doing, I think, is the same as for snap, if the program is running [in a flatpak](https://dxr.mozilla.org/mozilla-central/rev/5f8aeb02af2259acfceed9e1abe987849fbb67ca/toolkit/system/gnome/nsGIOService.cpp#31-32).

They probably also need a more fine-grained way to instruct firefox to use a portal for the file chooser without affecting other functionality:
> Setting GTK_USER_PORTAL=1 [sic] to get KDE native dialog is generally not a good idea. The GTK_USER_PORTAL variable is used to detect if the app runs as a flatpak and that means it cannot use the native print dialog and look for mimetype handlers in Firefox.

(Here's why it doesn't actually check the value of GTK_USE_PORTAL:
https://dxr.mozilla.org/mozilla-central/rev/5f8aeb02af2259acfceed9e1abe987849fbb67ca/toolkit/system/gnome/nsGIOService.cpp#35)
