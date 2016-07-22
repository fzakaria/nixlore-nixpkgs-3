From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos does not ensure bashInteractive is installed when the default shell isn't bash
Date: Fri, 22 Jul 2016 17:56:11 +0000
Message-ID: <4260.c234611965@nixpkgs.nixlore.dev>
In-Reply-To: <4260@nixpkgs.nixlore.dev>
References: <4260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4260#issuecomment-234611965
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an even worse experience with all this.

The docs suggest that I can make zsh my default user shell by using the path:
`/run/current-system/sw/bin/zsh`

But whenever I run nix-shell from within zsh, I end up with:
`/run/user/1001/nix-shell.whatever/rc: line 1: zsh: command not found`

It works by adding `--command zsh`, and it works with ugly characters when running other commands.
