From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An experience with NixOS.
Date: Wed, 12 Nov 2014 01:04:55 +0000
Message-ID: <4952.c62653355@nixpkgs.nixlore.dev>
In-Reply-To: <4952@nixpkgs.nixlore.dev>
References: <4952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4952#issuecomment-62653355
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notes:

 1) For the overall design of the language and concepts, Eelco's papers are (for better or worse) the best place to look, I think. They describe the language, its motivations, and NixOS rather thoroughly. Some good starting points are [Nix: A Safe and Policy Free System for Software Development](http://nixos.org/~eelco/pubs/nspfssd-lisa2004-final.pdf), and [NixOS: A Purely functional Linux distribution](http://nixos.org/~eelco/pubs/nixos-icfp2008-final.pdf).

  It's been known for a while that unfortunately documentation is lacking on a few of these fronts. It's absolutely something we need to fix (I too think the NixOS on-boarding and beginner material is fairly sub-par).

 2) Related to the above, there is no true BNF describing the Nix parser, unfortunately. This was a question raised recently in an attempt to write another Nix implementation in Haskell. A proper BNF is something that should be easy to add to the documentation somewhere.

 3) I am confused by your inquiry about libraries being available. `libx11`, `libxau`, etc are all readily available in Nixpkgs (if they weren't, many other things would not be either). Your query of `ls /nix/store` does not tell you anything useful or meaningful. You must query the actual repository, which is described using Nix. For example:

```
$ nix-env -qa | egrep -i '(libx11|libxau)'
libX11-1.6.2
libXau-1.0.8
```

 In your paste of the Emacs `default.nix` file, one dependency is specified as `x11`. This is not the same as `libX11` - indeed, `x11` is actually a meta-package which encompasses the modular Xorg framework and many libraries, including `libXext`, `libXft`, `libX11`, etc etc. You may determine this by looking at what the name `x11` is bound to in `pkgs/top-level/all-packages.nix` and seeing what other packages it incorporates.

That said, I'm afraid I cannot help you with SBCL or StumpWM. I use neither. As it stands today, the NixOS community is structured such that all Nix users are, in essence, de-facto Nix developers. This community is still so small it is almost a requirement for you to use it regularly. In return, most of us believe the benefits are massive enough to deal with that. But it is not true of everyone. That is an understandably painful reality, but it's a reality we cannot yet change. Hopefully in the future we can have enough users and dedicated maintainers to alleviate this burden from the userbase, and StumpWM and SBCL and X number of other things will just work for anyone who wants them, with no effort.

If a package is broken or outdated or unmaintained (which happens with any distro), it almost always falls to a user who wishes to use that software to maintain it, I'm afraid. Have you tried asking on the `#nixos` channel on freenode? I've found many helpful people there in my time who may be willing to assist you in getting a more recent SBCL and StumpWM working.

---

Oh, and one final thing about your 'editors note' (which I'll quote to ensure everyone can read it for the future):

```
# Fix the tests [editor's note: 'fix' the tests by removing them? fuck you.]
```

If you wish to behave this way, I'm afraid my impression is that your mind about how to conduct yourself in public spaces is fairly made up - and no amount of honest actors will change that behavior or attitude.

I can understand frustration at using new software and being perplexed by it. But your tone in here is pretty clear. And I imagine those aren't attitudes or tone we want anyway - besides, nothing brought you here beyond your own desires.

So, if that is the case, maybe it would be best for you to find a community that does appreciate that sort of attitude - perhaps the Common Lisp community does. Or the Xbox Live community, perhaps.
