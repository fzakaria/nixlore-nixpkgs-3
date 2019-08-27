From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Harmonize Gnome3 Defaults
Date: Tue, 27 Aug 2019 01:13:54 +0000
Message-ID: <67522.c525093714@nixpkgs.nixlore.dev>
In-Reply-To: <67522@nixpkgs.nixlore.dev>
References: <67522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67522#issuecomment-525093714
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems upstream has moved to Evolution to World so it isn't in core-utilities. We're missing a default email application.
> 
> Do we need one? Lot of people use web mails these days.
> 
> > We could either re-add it or swap it for Geary. I'd recommend the latter, and it seems to already be planned
> 
> Works for me, as that is what I use.

The traditional suite of applications usually contains some sort of email client.
I guess I'll add Geary :+1: , it's already going fine in Pantheon as a replacement for their in development mail application.



> > Do we want to remove telepathy from the defaults?
> > It's runtime optional in gnome-shell, though I think for this to work in NixOS we'd have to use `sessionPath` but it would be limited to the `telepathy` module. We'd then have to disable the functionality in the default apps.
> 
> I would rather keep it for now (at least until they drop support). It would be in line with our custom of building packages with as wide feature set as possible. Though, if it is only a runtime dependency (via `GI_TYPELIB_PATH`) maybe it would be permissible.

It does seem they've already dropped it from core
* https://gitlab.gnome.org/GNOME/gnome-build-meta/merge_requests/24

> You know my abhorrence of sessionPath, so the only alternative would be something like gnome-shell-with-packages and I am too lazy to implement that. The harder part would actually be the need to decouple gnome-shell from gnome-session and we already need that for Shell-less Flashback so maybe, it is not such a bad idea.

Right, I think if it needs to work that could bleed into the larger scheme we could make it a priority for 3.34 and the next release.


> > I don't think we should include `gnome-boxes` default. I'm pretty sure it'd bring in some pretty large dependencies, I don't think a default experience needs a virtual machine application.
> 
> I agree with cutting out Boxes for being huge.
> 
> > Though we do need something in the future for remote desktop viewing.
> 
> Does that need to be in core-utils? It feels like a too specialist task to justify such a huge closure.

Yeah, I don't think `gnome-boxes` is a good candidate to be in core anything because it's so large.
Previously we shipped a remote desktop viewer "vinagre", not sure if there's an equivalent.

> > Add `seahorse` default. It was recently added to world
> > My opinion is that it's a useful application for secrets which are already managed default.
> 
> How often does one need it though? I run it maybe once a year when Polari somehow stops being able to use the stored passwords and I need to re-enter them manually.

Well I was thinking, it's a utility linked to `gnome-keyring` which is a service needed default.
So general use of the tools the DE provides us. Think of it as a utility like `baobab` which may not get frequent use.

> > Remove vino
> 
> We need to keep it until https://gitlab.gnome.org/GNOME/gnome-control-center/issues/212 is resolved.

Ahh, now I see why I was unsure about that. A todo for when it's ready.
