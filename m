From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5*: Enforce strict compatible version paths
Date: Sun, 28 Jul 2019 21:48:09 +0000
Message-ID: <65526.c515797889@nixpkgs.nixlore.dev>
In-Reply-To: <65526@nixpkgs.nixlore.dev>
References: <65526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65526#issuecomment-515797889
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The user profile applications will not be able to find input methods, themes, etc. anymore.

At least for the input method, I found out that Qt is able to resolve the one I use. I assume, though, it may not end up being true for all of them, and for all things.

> (This is an exaggeration: we could just rewrite `dlopen()` instead.)

I don't think it'd be enough; I think any file access would need to be checked. Isn't there more than `.so` resources that can be loaded, like QML resources and such? (Though I'm not sure.)

* * *

> Here are my controversial reasons we may not care about this breakage:
>
> 1. nix-env and user profiles were always a bad idea and effort expended supporting them is wasted.
> 2. The only way to make Qt applications work 100% correctly under Nix is to build them in an FHS chroot and Flatpak them, and everything is going to be broken for somebody until we do that anyway. [...]

~I'm still waiting on the controversial bit~. I much rather we decisively break under those circumstances, than have almost working, but brittle solutions. It's not ideal to break what seems to be working now, but in the end it should end up being easier on end-users. I'm not even sure that `nix-env` will break that much, from the limited testing I did.
