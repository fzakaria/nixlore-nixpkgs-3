From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 22 Mar 2019 16:12:32 +0000
Message-ID: <57027.c475681578@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-475681578
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems like we just need to pass `nls=enabled`, not sure why the auto doesn't actually yield true in our case :man_shrugging:.

I already fixed the reference to the gettext directory in glib-gettextize, do we need to anything else here?
https://github.com/NixOS/nixpkgs/blob/bf87eb815deb30582bcbd10cef7315a9759e6797/pkgs/development/libraries/glib/default.nix#L138

A bit of planning: since we now need to do a big rebuild with glib I'd suggest we do this:
- squash and rebase on master
- pick the gdk-pixbuf commit from staging (to avoid a merge conflict)

That way we should be able to bypass staging/staging-next which is pretty backed up at the moment.
