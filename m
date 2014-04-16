From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide better defaults for packages with plugins or useful hints
Date: Wed, 16 Apr 2014 19:30:48 +0000
Message-ID: <2021.c40641708@nixpkgs.nixlore.dev>
In-Reply-To: <2021@nixpkgs.nixlore.dev>
References: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-40641708
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kirill Elagin notifications@github.com writes:

> @bluescreen303 That fact that this, unfortunately, won't solve _your_
> issue doesn't mean that this proposal doesn't do any good. I was
> talking about the issue of different flavours of final applications,
> not libraries, and this proposal, indeed, does solve this issue.

I agree on that. Don't get me wrong. I'm not against the proposal.
But I think it might be of limited use if we just target "final
applications". It would be far greater if we can have some kind of
system-wide flavours ("no-x11", "dont-care-about-patents", "minimal").

> Speaking about libraries, there is probably no _easy_ solution to what
> you are talking about. That's just how Nix works by design—enabling
> some option in the library doesn't change anything until you
> explicitly tell every single application to use that library with this
> option enabled.

That's what packageOverrides is for, telling every other package to use
a different version. But, as stated, this can cause massive rebuilds.

I understand this is by design and it's the behaviour I want. But a
little less rebuilding would be nice :)

> Well, at least, this way it will be possible to have all the video
> players in, at least, to flavours: with minimal and with full sets of
> codecs. That's better than nothing, right?

I don't see how application flavours will help here.
For codec support, the players themselves don't change, it's all about
the ffmpeg or gstreamer libraries they use. So that's the place to
override. Of course every player can get a flavour that just gets
forwarded "downstream", but that's a bit messy.

As in:

playerA: buildDepends = if flavour == "minimal" 
                          then [(ffmpeg.flavour "minimal")]
                          else [ ffmpeg ]

or

playerB: buildDepends = [(ffmpeg.flavour flavour) (libvpx.flavour flavour)]

of course this can get messy if flavours are not exactly the same on
those packages.

In the end, I don't think passing down options/configs/flavours like
this, just so they can be applied at "final applications" is a nice
thing to do. It might even involve multiple levels in some spots.
So I'd rather directly target the packages that have these options and
tell every other package to use these. 

> Then we can, maybe, think about some kind of options respected by
> certain groups of packages, like having `mediaplayer.codecs.unfree`
> option that will trigger unfree codecs support in all the
> media-players at once.

This already exists. use packageOverrides to override ffmpeg/gstreamer
and every mediaplayer that depends on it will benefit.

I do like the flavour idea, but I would layer it on top of
packageOverrides. So a flavour essentially becomes an attrSet to
override "pkgs". Then we can truly do cross-package configuration
settings.

flavours = {
  noX11 = {
    emacs = emacs.override { x11Support = false;};
    transmission = ...
  };

  patentedCode = {
    freetype = freetype.override { infinalitySupport = true; };
    mesa = ...
  };
};

Only targeting "final applications" seems of limited use. Of course if
that's just the use you're after I'm not against implementing it :)
But we have to be wary this doesn't get abused to build these
target-library-flavours-through-every-final-application-that-depends-on-it
trees.

> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/2021?utm_campaign=website&utm_source=sendgrid.com&utm_medium=email#issuecomment-40627970
