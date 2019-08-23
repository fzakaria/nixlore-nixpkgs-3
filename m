From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Fri, 23 Aug 2019 15:58:19 +0000
Message-ID: <38535.c524369071@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-524369071
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as the `walters` theme exhibits unexpected behavior compared to the typical ZSH defaults because it modifies values other than `PS1`

By that logic we should not set `HISTSIZE` and `SAVEHIST` either, nor should we do any `setopt`s, since for configs that don't explicitly override all of those (nor disable `global_rcs`) could also give "an unexpected behavior".

> because it modifies values other than `PS1`

Arguably, if for a prompt "X" a sequence of zsh commands `prompt Y ; prompt X` gives different results for different "Y"s then prompt "X" should be considered buggy.

In any case, that and, thus, your particular problem can also be trivially solved by doing `prompt off && prompt X` for your particular `X` in your `~/.zshrc` as `prompt off` resets _all_ prompt variables.
