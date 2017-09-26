From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 07:16:39 +0000
Message-ID: <9682.c332108409@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332108409
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand what's being renamed if the package's files are the same name?

Right now, I can type `nix-shell -p haskellPackages.sdl2-ttf`, and have an environment with `sdl2-ttf` version `1.0.0`, which is outdated, and unusable.

I expected to get the latest package, since I didn't explicitly provide a version, but instead I got an old version, and had to learn that the hard way.

> then yes it should probably ideally be changed.

What you are saying is that `sdl2-ttf` should be changed to be version `2.0.1`. But how did we get here in the first place? We can't specify versions for dependencies, so all the packages that already existed that depended on version `1.0.0` made `1.0.0` the default version, even though it's practically a different library from `2.0.1`. The reason `sdl2-ttf_2_0_1` exists is that *we can't specify a version for dependencies*. If we could, we would *never* have gotten into this mess.

> I guess it might be dependent/related to the packages themselves and what sort of infrastructure they use

haskellPackages are automagically generated from hackage.

> But so, is there a problem apart from that though?

At the beginning of this thread, @mayhewluke described several.

The most interesting to me was that he wanted to use an older version on purpose. Since that version has no expression, he can't, but the larger problem is that *he couldn't even try*.

Right now, expressions have a version, but that version can't be referenced by buildDependencies. If they can, it's an exception to the rule.
