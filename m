From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Converting the Wiki over to GitIt and making portable packages for nixpkgs
Date: Sun, 22 Jun 2014 23:26:44 +0000
Message-ID: <3057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3057
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding: #1960
Credit to: @chexxor, @deepfire

Since there has been a discussion about it (on the mailing list and here on github, though I'm to lazy to link) I thought I might as well setup an issue so that we don't flood the other non-specific issues with the particular subject of switching wiki solutions over to **GitIt**. We want to test out the **GitIt** solution to let developers clone and commit to the wiki using their prefered markdown or markup languages, or alternatively use the **GitIt** web interface, which I will help fit in to the new NixOS web-site web-design. If we'er succesfull in setting up an environment on the test box we have that everyone can agree on we will package the wiki data as _nixos-wiki_ and setup appropriate _NixOS_ services that can include _nixos-wiki_ as a build requirement.

Here are the project specific goals:
- Replicate the _NixOS_ Wiki in it's entirety, save for the front page which will be remodeled and restructured by @chexxor
- Base the packaging and launching procedures on the focus of making **GitIt** work with any (compatible) sshd and git backend available in _nixpkgs_ in a secure and stable manner.
- Create a process where a user can register using either `git-shell` through SSH or through the **GitIt** web-interface and still be able to log in to either of the interfaces.
- For the sake of making the `nixos-wiki` package ready for multi-purpose use the contents of `nixos-wiki` should have a virtual GNU directory, like `/usr/doc/nixos/wikidata`, so that it fits in to a general UNiX environment that is not _NixOS_ and can be used by outside services without to much further a'do (debatable?)
- Setup the _NixOS_ services `services.gitit` (for GitIt standalone) and `services.gitit.nixos.org` (for fetching and setting up a standard _NixOS_ Wiki in to their `nix-env`). Both will have a set of options, which have not yet been decided upon.
- Incorporate the **GitIt** templates with the `nixos-website` repo under "wiki" so that the template uses the libraries and assets of the main web-site to facilitate conformity.

You can check out the code for **GitIt** here:
_https://github.com/jgm/gitit_
We've already setup a little server, you know the one:
**http://dreamsindigital.net**

It's all still very much an experiment, our attempt to bridge that developer-documentation gap. As it stands we're just trying to get **GitIt** to run under expected conditions on the server we setup (**debian 7.0** + **nix**), setup the best **GitIt** conditions for the _Nix(OS) userbase_ and THEN finally making an environment and packaging it all for _NixOS_ in _nixpkgs_. All the tools are available in _nixpkgs_, so it's merely a question of pieceing it together in to a `nixos.services` expression, copy-pasting the data from the wiki or possibly getting that data on e-mail so we can be saved all that work and really put **Pandoc** to the test, and then packaging the _nixos-wiki_ as data only (as it should really be a base for converting the wiki doc from one format to the other using pandoc, so that any package can include it in the markdown that they prefer, like if for instance you wanna make your own wiki-reading client in xmonad).

Here's a lazy, copy-pasted half-assed attempt at making a registration process using git-shell, to start the conversation in one specific direction: how can the user register through either `git-shell` or the **GitIt** web-interface and get access to both when registering in either one?

http://lpaste.net/106092

This is ment to be (at the moment) just a temporary fix to setup an automated process of getting users on to the GitIt wiki at dreamsindigital.net. As it stands the script is very hackish, faulty (in which way to point directories and files - if `git-shell` is restrictive enough - in the way that it's written in it's entirety) and shouldn't be used for anything else than currently testing this temporary setup and will eventually be replaced entirely with something that works in any _NixOS_ env setting and that makes backends shake to the same rhythm. But we would really appreciate some input on this, as making the user registration part is the largest hurdle in front of us right now (we are not l33t h4x0rs... we should be ashamed of our selves). Any suggestion in regards to making **GitIt**, _git_ and _sshd_ play nice and safely together would be appreciated.

I've tried very hard to meet the requirements and directives of _nix_. But any feedback on any misconceptions behind _nix_ or _NixOS_ that I might have missed is also very much appreciated.

In short: We have not setup pkgs yet and will not do so until we get some things clear.

Thanks for reading!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3057
