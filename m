From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs infrastructure tracking issue
Date: Sat, 23 Nov 2019 22:05:19 +0000
Message-ID: <66303.c557837086@nixpkgs.nixlore.dev>
In-Reply-To: <66303@nixpkgs.nixlore.dev>
References: <66303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66303#issuecomment-557837086
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents:
I am fairly happy with my [nix-doom-emacs](https://github.com/vlaci/nix-doom-emacs) derivation.
There are two challenges packaging doom in its current state:
1. It uses [straight.el](https://github.com/raxod502/straight.el) for package management. I had to create a [wrapper](https://github.com/vlaci/nix-straight.el) to present an Emacs package set as a straight repository. IMHO upstream straight.el could be extended with a "package lock" functionality (like npm, cargo, etc): it could write a json file containing packages needed. This information then could be used to
    1. populate the straight repository from the nix store
    2. or a more fine-grained solution would be to have something like [pip2nix](https://github.com/johbo/pip2nix) which generates derivations on the fly from Python dependency specifications.
2. Unfortunately doom uses its installation directory for persisting run-time state. It'd need an upstream fix to package without [hacks](https://github.com/vlaci/nix-doom-emacs/blob/master/nix-integration.patch)
