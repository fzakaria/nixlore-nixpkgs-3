From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standard gentoo-like "use" flags across nixpkgs
Date: Sun, 05 Mar 2017 22:54:33 +0000
Message-ID: <12877.c284270387@nixpkgs.nixlore.dev>
In-Reply-To: <12877@nixpkgs.nixlore.dev>
References: <12877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12877#issuecomment-284270387
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is exactly what the original version of #6968 did with
`nixpkgs.config.common` option (see several of my first comments in that
PR), but those changes were cut as unorthodox and the PR was trivialized
to the point of doing nothing in that regard.

However, I still rebase those original changes on top of master since I
can't live without them (they bitrotted considerably after two years of
rebases, though).

Personally, I do some crazy stuff with `nixpkgs.config`, I turned it
into something like "NixOS options", pretty much. But even old mild
version of that was rejected as unorthodox.

Still, I think I can extract something agreeable for everyone from my
personal branch

* if we can agree that `nixpkgs.config` option is useful and not
  actually deprecated,

* we force `*Support` and `with*` package options defaults into package
  definitions (this is the part I constantly fix on rebasing)

~~~~
pkg = callPackage ./something.nix {
   someSupport = true;
};
~~~~

breaks the thing. That `someSupport` need to be in `./something.nix`,
not in `all-packages.nix` (it's also cleaner that way, IMO).

* (optionally) we agree to rename all `*Support` options into `with*` or
  vice versa, or you'd have

~~~~
nixpkgs.config.common = {
  x11Support = false;
  withX = false;
  withX11 = false;
};
~~~~

in your `configuration.nix`, which is meh.

What I do in my branch to achieve this is simple: I have `callPackages`
look at `nixpkgs.config.common` and apply those options to everything
(my version does much more, including several different `callPackages`,
but we shall ignore that for now).

But that change alone is useless since defaults in `all-packages.nix`
will override the `common` options. The change needed to make it
actually work for all packages is huge.

I'm not extracting it from my wizardry (it's like a day of work, if not
more) until people say they sure they want it.
