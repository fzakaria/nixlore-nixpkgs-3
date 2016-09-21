From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install doesn't ask for root password anymore
Date: Wed, 21 Sep 2016 22:14:23 +0000
Message-ID: <18808.c248758726@nixpkgs.nixlore.dev>
In-Reply-To: <18808@nixpkgs.nixlore.dev>
References: <18808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18808#issuecomment-248758726
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argl, this definitely needs to be fixed :-(

The idea is to find out if the closure has `mutableUsers` turned on or off, without invoking invoking a nix evaluation (since with `--closure` we may only have the output and not the nix source).

Right now I can only think of parsing the json out of `grep users-groups.json$ /nix/var/nix/profiles/system/activate`. That's quite ugly. Maybe a better solution would be to modify the `nixos/modules/config/users-groups.nix` so that it creates a `/etc/static/mutable-users` whose existence we can test?
