From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-zsh-completions only works when installed in the profile
Date: Tue, 30 Jan 2018 17:09:31 +0000
Message-ID: <34333.c361663714@nixpkgs.nixlore.dev>
In-Reply-To: <34333@nixpkgs.nixlore.dev>
References: <34333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34333#issuecomment-361663714
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, I don't even have `` /run/current-system/sw/share/zsh``.

In my config, I have:
``environment.shells = [ pkgs.zsh ];``
``programs.zsh.enable = true;``
``users.defaultUserShell = pkgs.zsh;``
``users.shell = pkgs.zsh;``

I recently tried commenting out a few of those, to get rid of redundancy, but ended up with an unbootable system, so I put it all back.

Here is my full config:
https://github.com/magnetophon/nixosConfig/blob/master/common.nix
