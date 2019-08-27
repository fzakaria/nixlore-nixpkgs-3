From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Harmonize Gnome3 Defaults
Date: Tue, 27 Aug 2019 07:21:58 +0000
Message-ID: <67522.c525174761@nixpkgs.nixlore.dev>
In-Reply-To: <67522@nixpkgs.nixlore.dev>
References: <67522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67522#issuecomment-525174761
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Do we want to remove telepathy from the defaults?
> > > It's runtime optional in gnome-shell, though I think for this to work in NixOS we'd have to use `sessionPath` but it would be limited to the `telepathy` module. We'd then have to disable the functionality in the default apps.
> > 
> > 
> > I would rather keep it for now (at least until they drop support). It would be in line with our custom of building packages with as wide feature set as possible. Though, if it is only a runtime dependency (via `GI_TYPELIB_PATH`) maybe it would be permissible.
> 
> It does seem they've already dropped it from core
> 
>     * [gitlab.gnome.org/GNOME/gnome-build-meta/merge_requests/24](https://gitlab.gnome.org/GNOME/gnome-build-meta/merge_requests/24)

I was looking at it from NixOS perspective – that is dropping support from GNOME Shell code base. Every disabled feature means someone will probably need to rebuild the package with the feature enabled and will not be able to use the binary cache. At least with wrappers we would avoid GNOME Shell rebuild but , until https://github.com/NixOS/nixpkgs/issues/67546 is fixed, gnome-session will still be affected.

> Previously we shipped a remote desktop viewer "vinagre", not sure if there's an equivalent.

I am afraid GNOME decided it belongs into Boxes, so no separate app. Well, we do have Remmina but it is far from lightweight itself.

> Well I was thinking, it's a utility linked to `gnome-keyring` which is a service needed default.
> So general use of the tools the DE provides us. Think of it as a utility like `baobab` which may not get frequent use.

It is pretty small and unobtrusive so I am not against it.
