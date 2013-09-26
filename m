From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.YouCompleteMe: update to ee12530df0
Date: Thu, 26 Sep 2013 20:23:21 +0000
Message-ID: <1012.c25200509@nixpkgs.nixlore.dev>
In-Reply-To: <1012@nixpkgs.nixlore.dev>
References: <1012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1012#issuecomment-25200509
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

augeas will not help me because it will only take more of my time making changes for what reason?
However if you jump in and start hacking read this first:
https://nixos.org/wiki/Open_issues:ways_of_updating_sources_automatically

Then add your solution. Even adding a link to augeas could be helpful.

I agree that nix-repository-manager should be using fetchgit instead eventually.

About general solutions: Again augeas will not help you. The real problem is that
eg ruby, scala, java, perl , python, php (and whatnot) - there are more packages than are widely used.
Still sometimes you might need all of them.

For instance I've successfully packaged hackage (Haskell) and rubyforge (ruby).
I can install >  60.000 packages easily except that I didn't test them all.

I feel bad about adding huge databases to nixpkgs and update them regularly.
I think we need to move this "source" of packages to a server and get it as needed only

You can find some documentation here:
https://nixos.org/wiki/Nixpkgs-haskell-overlay
https://gitorious.org/nixpkgs-ruby-overlay

The main problem is that for real life you need both: stable and
experimental git(hub) based sources. Eg rails or plone like
applications can have 30+ dependencies easily.

I feel that moving this all into nixpkgs is too much so that we need a different solution:
creating packages on the fly based on trusted sources. At the moment I have to work
for living, not for joy. So I cannot implement what I have in mind :(

Here is a link showing what nix-repository-manager does for haskell:
https://github.com/MarcWeber/nixpkgs-haskell-overlay/blob/master/pkgs/additional-packages.nix

An outdated hackage dump can be found here:
https://github.com/MarcWeber/nixpkgs-haskell-overlay/blob/master/hackage/hack-nix-db.nix
