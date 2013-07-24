From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Add package.el builder & packages
Date: Wed, 24 Jul 2013 22:39:38 +0000
Message-ID: <664.c21521877@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664#issuecomment-21521877
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed a final update to the automatically generated package list. 

This should be ready for merge now. Sorry for the long (10 days) delay from my last communication. I just lost some focus...

One thing to mention is that I added a `recurseIntoAttrs` to the emacs24Packages stuff, so they appear in `nix-env -qa '*'`. I'm not sure if this causes other side effects (will hydra try to build the packages?). If it does, I'm totally fine with removing that call and forcing the user to use `nix-env -iA pkgs.emacs24Packages.${bla}`
