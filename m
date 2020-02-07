From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't set background to black if ~/.background-image not present
Date: Fri, 07 Feb 2020 13:37:30 +0000
Message-ID: <78346.c583392204@nixpkgs.nixlore.dev>
In-Reply-To: <78346@nixpkgs.nixlore.dev>
References: <78346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78346#issuecomment-583392204
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks for the update :) Then this behaviour might be hardware/driver dependant :o

Not sure what we should do in this case / how many users are affected.
i3 can probably do nothing about this (as that should break `~/.xsession` scripts and our `extraSessionCommands` without extra hacks) and the only thing we can do is probably to add `${pkgs.xorg.xsetroot}/bin/xsetroot -solid black` to `nixos/modules/services/x11/window-managers/i3.nix` right before `${cfg.extraSessionCommands}` (but this would only cover i3 and kinda restore the previous behaviour with the exception that it now runs before `extraSessionCommands` but it might still run after `~/.xsession` (haven't looked into this)).
