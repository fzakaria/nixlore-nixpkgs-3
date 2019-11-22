From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add my .vimrc straight to config file?
Date: Fri, 22 Nov 2019 22:15:43 +0000
Message-ID: <26754.c557714649@nixpkgs.nixlore.dev>
In-Reply-To: <26754@nixpkgs.nixlore.dev>
References: <26754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26754#issuecomment-557714649
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the future how do I know the existence of such options?

The nixpkgs manual has [a section on vim](https://nixos.org/nixpkgs/manual/#vim), as do the [nixos wiki on vim](https://nixos.wiki/wiki/Vim). And there is always nixpkgs.git itself.

There is no man page per package, but editors like vim are special enough to get a place in the nixpkgs manual :-)

> nix-shell default.nix puts me in a custom environment but the options for neovim don't seem to get applied. Am I doing something wrong here?

`nix-shell default.nix` sets up an environment for _hacking_ on the given derivation, not an environment where the derivation is built and activated (i.e. bin/* in PATH etc.). Try `nix-build default.nix` instead and run `./result/bin/vim`. Or install it directly with `nix-env -i -f default.nix`.
