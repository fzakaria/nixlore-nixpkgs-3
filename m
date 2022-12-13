From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 13 Dec 2022 19:23:26 +0000
Message-ID: <50209.c1349571310@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-1349571310
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unfortunately, `zulip_bots` has a dependency on pip. :'(
> 
> It doesn’t actually use Pip unless the user invokes the silly `--provision` mechanism to auto-install dependencies; that’s obviously not going to work on Nix so we can skip it. (I’ll see if we can rip it out upstream.)

Makes sense, for now, I would need to edit the `zulip_bots` requirements to remove it, so I will just make it work with.

> 
> > Alas, `yarn2nix` is semi-broken, given it's stuck at Yarn v1
> 
> Yarn v1 is what we’re on. Later versions are effectively a different project, so it’s not surprising they’d need different Nix tooling.
> 
> Admittedly, we probably won’t want to stay on Yarn v1 forever, and pnpm2nix looks bit-rotted, so maybe NPM is the logical long-term choice.

I think, ironically, this is the most supported one, at the moment. Plus, `npmlock2nix` has been improved for V2 lockfiles from what I have seen, so plenty of good options for NPM packages.

> > whereas `yarn2nix` force to commit the `yarn.nix`.
> 
> FWIW, this is a Hydra restriction (no IFD), not a `yarn2nix` requirement—I guess it hasn’t been spelled out here, but speaking for Zulip upstream, we are interested in migrating to Nix there, in which case we won’t be bound by Hydra restrictions.

Right, on my part, I am interested into upstreaming Zulip packaging into NixOS for self-hosting, so I am bound by Hydra restrictions :P.

More generally, this is not only a Hydra restriction, committing a very large `yarn.nix` is annoying for everyone increasing drastically the size of the repository, so having a nice solution for this is appreciated.

> > I met #174114 and frankly, I have no idea what is going on.
> 
> I haven’t investigated, but I wonder if [js2nix](https://github.com/canva-public/js2nix) works better?

Did not try, but, as `buildNpmPackage` is quite efficient to this, I will not try and focus on assembling everything to have a self hosted prototype.

> > now I met my end on this dependency https://github.com/kichik/tlds/blob/master/setup.py
> 
> That’s wacky, but the PyPI wheel should work, right?

Tried multiple things but uncertain, I have a lot of changes to send back upstream on poetry2nix related to the changes being used.

For example, `py3dns` have fun by reading `/etc/resolv.conf` at install-time… :') — so I added a patch to disable nameservers discovery at install-time.
