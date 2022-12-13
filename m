From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 13 Dec 2022 19:12:08 +0000
Message-ID: <50209.c1349544978@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-1349544978
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, `zulip_bots` has a dependency on pip. :'(

It doesn’t actually use Pip unless the user invokes the silly `--provision` mechanism to auto-install dependencies; that’s obviously not going to work on Nix so we can skip it. (I’ll see if we can rip it out upstream.)

> Alas, `yarn2nix` is semi-broken, given it's stuck at Yarn v1

Yarn v1 is what we’re on. Later versions are effectively a different project, so it’s not surprising they’d need different Nix tooling.

Admittedly, we probably won’t want to stay on Yarn v1 forever, and pnpm2nix looks bit-rotted, so maybe NPM is the logical long-term choice.

> whereas `yarn2nix` force to commit the `yarn.nix`.

FWIW, this is a Hydra restriction (no IFD), not a `yarn2nix` requirement—I guess it hasn’t been spelled out here, but speaking for Zulip upstream, we are interested in migrating to Nix there, in which case we won’t be bound by Hydra restrictions.

> I met #174114 and frankly, I have no idea what is going on.

I haven’t investigated, but I wonder if [js2nix](https://github.com/canva-public/js2nix) works better?

> now I met my end on this dependency https://github.com/kichik/tlds/blob/master/setup.py

That’s wacky, but the PyPI wheel should work, right?
