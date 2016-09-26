From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 16:44:39 +0000
Message-ID: <18934.c249626278@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249626278
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I would keep the nix-generated set, if you happen remove it,
I would just revert that and start updating MELPA in my own branch of
rejected pull requests and their extensions (which is ~100 patches ahead
of nixpkgs already anyway).

I really want all of my systems with all the configs to be generated
from a repository with branches (yes, from time to time I have to have
branches in my nixpkgs and backport commits between them) with proper
rollbacks (yes, including everything, it saved my ass at least twice,
I'm okay with sacrificing x5 disk space for that, if necessary, this is
one of the two reasons I use nix).

Now, I understand your pain of MELPA updates, I think there are are
several options (assuming we still want to package them in nix):
- (mentioned above) just automate it and ignore huge commits to nixpkgs,
  delegate updates,
- (mentioned above) automate it, but filter packages, so that
  only a subset (the problem is which subset?) of them remains in nixpkgs,
  and interested parties could extend those themselves, when needed,
- (not mentioned?) automate it, move it to a separate repository and
  start using submodules in nixpkgs and/or make it into a separate
  channel.
  
  Personally, I would be totally okay with pulling a couple more
  repositories / channels on updates.

I would prefer the last variant, not only for emacs, but also for
Haskell packages, btw.

What is needed here, I think, is we should standardize the interface for
nixpkgs' package sets updates. I would love to be able do

```
$ cd ~/src/nixpkgs; nix-build -A nixpkgs-package-sets;
$ ./result/bin/nixpkgs-package-sets --update emacs --update-nix '*'
(this fetches MELPA and regenerates all the nix files)

or, say, only some of them:

$ ./result/bin/nixpkgs-package-sets --update emacs --update-nix 'magit*'
(this fetches MELPA and regenerates all the nix files, but leaves
everything that does not match "magit*" regexp in the old state)

(one can then check that they and their deps actually build with
`nox`)
```

and have it do all the things, or fail (leaving the tree in a clean
state), without fumbling in different sub-directories of nixpkgs.
