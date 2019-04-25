From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Thu, 25 Apr 2019 19:06:40 +0000
Message-ID: <60198.c486800156@nixpkgs.nixlore.dev>
In-Reply-To: <60198@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#issuecomment-486800156
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I looked at the repos and it doesn't seem that any of them use odd versions to indicate unstable. I'm not actually sure it's so common that it should be the default policy for us.
> 
> I would say about 90% of packages hosted on GNOME servers, the packages with `updateScript` should have a correct version policy set so `grep`ing nixpkgs can give you pretty acurate image.

What do you mean?
Do we need to add the policy? Do they have that policy upstream?
Ohh okay, this odd policy is just the default for GNOME packages, alright.
I take my statement back, it's probably the right default.

> > However I noticed that some of the packages have been abandoned for quite a while and aren't used anymore - I'll probably remove them in another PR or start a discussion in an issue.
> 
> At least glabels and ekiga have a new major release in the works. opal will probably be updated with ekiga.
> 
> Maybe we can get rid of pangox-compat if nothing else depends on it.
I'm speaking about hyena (and the only program that uses it: pdf-mod) and polkit-gnome.
