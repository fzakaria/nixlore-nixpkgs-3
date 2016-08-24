From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yelp: refactor build inputs
Date: Wed, 24 Aug 2016 16:29:48 +0000
Message-ID: <17950.c242127623@nixpkgs.nixlore.dev>
In-Reply-To: <17950@nixpkgs.nixlore.dev>
References: <17950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17950#issuecomment-242127623
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @myguidingstar! Thanks for the PR. A few things, though:
1. You got about half way there on adding groff. Right now if you look at the Travis tests, you'll see the error about the undefined variable`groff`. groff needs to be added to the function declaration before it will work, which is here: https://github.com/myguidingstar/nixpkgs/blob/70e670d6039fa44b504507230b2e7edf507c8bb0/pkgs/desktops/gnome-3/3.20/core/yelp/default.nix#L1-L4
2. The commit message would be improved by something like `yelp: adding groff to build inputs for man pages`

Please make those changes (keep it to a single commit, so alter your existing commit) and I'll merge this straight away.

Thanks!
