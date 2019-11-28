From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Remove lots of pygtk using software
Date: Thu, 28 Nov 2019 02:24:52 +0000
Message-ID: <74295.c559315192@nixpkgs.nixlore.dev>
In-Reply-To: <74295@nixpkgs.nixlore.dev>
References: <74295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74295#issuecomment-559315192
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > A lot of these programs that use pygtk, which is using python2, are just completely abandoned and nixpkgs doesn't need to hold onto them.
> > 
> > 
> > I don't understand. Presumably a lot of these packages actually still work as-is? Part of the beauty of nix is that we can have these live along new packages without worrying about version mismatches.
> > w.r.t. mcomix, it hasn't had a release for a while [but it's not completely dead](https://sourceforge.net/p/mcomix/git/ci/486f02eef164df451a72598ce5989a1b37b49c60/log/?path=) and [there's even MR for gtk3 support](https://sourceforge.net/p/mcomix/git/merge-requests/7/).
> > Unless the packages are broken, why remove them?
> 
> These are slight assumptions. I've mostly opened this so we can track what can be dropped that will never be ported, and what may have ports in process. Requesting review of the respective maintainers is part of this, so thank you for sharing this.
> 
> The premise of this PR is basically [#74282 (comment)](https://github.com/NixOS/nixpkgs/pull/74282#issuecomment-559125236). pygtk and python2 are deprecated. The underlying libraries don't have maintainers, so it doesn't matter if they're broken yet. There's nothing there to ensure their continued function.
> I started at the most critical severity, removal, because nixpkgs already has a large problem of packages with no maintainers and scattered abandonware.

I think technically (sadly) Python 2.7 is still not deprecated (https://pythonclock.org/).

>I think we should follow fedora and package that to supersede the previous package

Sounds good to me.

>They do not. pygtk no longer builds with current pango.

I see.
