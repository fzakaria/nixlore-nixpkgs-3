From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Harmonize Gnome3 Defaults
Date: Mon, 26 Aug 2019 23:21:53 +0000
Message-ID: <67522.c525070633@nixpkgs.nixlore.dev>
In-Reply-To: <67522@nixpkgs.nixlore.dev>
References: <67522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67522#issuecomment-525070633
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems upstream has moved to Evolution to World so it isn't in core-utilities. We're missing a default email application.

Do we need one? Lot of people use web mails these days.

> We could either re-add it or swap it for Geary. I'd recommend the latter, and it seems to already be planned

Works for me, as that is what I use.

> Do we want to remove telepathy from the defaults?
> It's runtime optional in gnome-shell, though I think for this to work in NixOS we'd have to use `sessionPath` but it would be limited to the `telepathy` module. We'd then have to disable the functionality in the default apps.

I would rather keep it for now (at least until they drop support). It would be in line with our custom of building packages with as wide feature set as possible. Though, if it is only a runtime dependency (via `GI_TYPELIB_PATH`) maybe it would be permissible.

You know my abhorrence of `sessionPath`, so the only alternative would be something like `gnome-shell-with-packages` and I am too lazy to implement that. The harder part would actually be the need to decouple gnome-shell from gnome-session and we already need that for [Shell-less Flashback](https://github.com/NixOS/nixpkgs/issues/47451#issuecomment-525066786) so maybe, it is not such a bad idea.

> I don't think we should include `gnome-boxes` default. I'm pretty sure it'd bring in some pretty large dependencies, I don't think a default experience needs a virtual machine application.

I agree with cutting out Boxes for being huge.

> Though we do need something in the future for remote desktop viewing.

Does that need to be in core-utils? It feels like a too specialist task to justify such a huge closure.

> Add `seahorse` default. It was recently added to world
> My opinion is that it's a useful application for secrets which are already managed default.

How often does one need it though? I run it maybe once a year when Polari somehow stops being able to use the stored passwords and I need to re-enter them manually.

> Remove vino

We need to keep it until https://gitlab.gnome.org/GNOME/gnome-control-center/issues/212 is resolved.
