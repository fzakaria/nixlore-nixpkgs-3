From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Thu, 27 Dec 2018 02:28:06 +0000
Message-ID: <43150.c450058333@nixpkgs.nixlore.dev>
In-Reply-To: <43150@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450058333
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, nowadays I just prefer to let users install an icon theme of their own choosing.

What is the correct thing to do?  Specify `hicolor-icon-theme` in `buildInputs`, then have the end-user specify something like `gnome3.adwaita-icon-theme` in `environment.systempackages`?

I'm guessing that adding `gnome3.adwaita-icon-theme` to `environment.systempackages` doesn't automatically add it to a system-wide `XDG_DATA_DIRS`, so how should this be setup?  Is there something in the NixOS options that will do this automatically?

> I just prefer to let users install an icon theme of their own choosing

As a developer, I'd rather have my application work for my users even if they don't have an icon theme setup correctly.  It's a really bad experience if someone runs my software and icons don't work correctly.  As a developer, I definitely want to avoid that.

Is there some way to set this up?  For instance, I'd like to specify that my app should use the adwaita icon theme, unless the user has their own icon theme set somewhere.  Do you know of a good way to do that?

The `roxterm` application also has this problem.  If the end user doesn't have their own icon theme setup, then icons don't appear.  I'd like to fix this so that icons appear even if the end user doesn't have their own icon theme setup, but I'd appreciate your input on how this should be resolved.

_edit_: I just took a look at both the nixos manual and the nixpkgs manual, and it doesn't look like there is anything about GTK icon themes.  It might be nice to add something about this to either the nixos or nixpkgs manual, depending on how it should work.
