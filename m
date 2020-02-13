From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-gtk-greeter background stays in i3 session
Date: Thu, 13 Feb 2020 22:37:54 +0000
Message-ID: <80040.c586006517@nixpkgs.nixlore.dev>
In-Reply-To: <80040@nixpkgs.nixlore.dev>
References: <80040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80040#issuecomment-586006517
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this seems to still be an issue ([other report](https://github.com/NixOS/nixpkgs/pull/78346#issuecomment-583370165)): Maybe we should add a workaround in the `i3` module?

From my other comment (https://github.com/NixOS/nixpkgs/pull/78346#issuecomment-583392204):
> i3 can probably do nothing about this (as that should break `~/.xsession` scripts and our `extraSessionCommands` without extra hacks) and the only thing we can do is probably to add `${pkgs.xorg.xsetroot}/bin/xsetroot -solid black` to `nixos/modules/services/x11/window-managers/i3.nix` right before `${cfg.extraSessionCommands}` (but this would only cover i3 and kinda restore the previous behaviour with the exception that it now runs before `extraSessionCommands` but it might still run after `~/.xsession` (haven't looked into this)).

cc i3 maintainers: @modulistic @fpletz @globin and most frequent module committer @ericsagnes

Feel free to add your thoughts/opinions (I'm not using i3 anymore).
