From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: neomake plugin not building
Date: Mon, 22 Feb 2016 22:47:54 +0000
Message-ID: <13044.c187423649@nixpkgs.nixlore.dev>
In-Reply-To: <13044@nixpkgs.nixlore.dev>
References: <13044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13044#issuecomment-187423649
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to hear. I'd still like to figure out what's going on before I make a PR. If the automatic process is broken it would be better to fix that than have to keep looking up the latest git commit for different packages by hand.

As I understand it, a maintainer should be able to put this file in a vim buffer: https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vim-plugins/vim-plugin-names
Then execute this process: https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vim-plugins/vim-utils.nix#L87
And get a list of the derivations for the latest versions of packages that can be pasted in here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vim-plugins/default.nix#L99

(Sidenote: is that actually right? I'm only guessing that's the plan for how derivations can be upgraded in bulk.)

Anyway, if someone more knowledgeable doesn't drop by I guess I can go ahead and make the PR for `neomake`, that will at least fix our current problem.
