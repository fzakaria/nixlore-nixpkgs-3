From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unibilium can't find ncurses terminfo dir
Date: Sat, 12 May 2018 15:35:21 +0000
Message-ID: <40404.c388563117@nixpkgs.nixlore.dev>
In-Reply-To: <40404@nixpkgs.nixlore.dev>
References: <40404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40404#issuecomment-388563117
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No custom terminfo files.
You are right about the flag meaning it's used as a default when there is no runtime variable. I am thinking `nix-shell --pure`

To be more explicit: unibililium requests the terminfo_dirs from ncurses and if not available defaults to `"/etc/terminfo:/lib/terminfo:/usr/share/terminfo:/usr/lib/terminfo:/usr/local/share/terminfo:/usr/local/lib/terminfo"` which has no intersection with the actual nixos values
`/home/teto/.nix-profile/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo:/etc/profiles/per-user/teto/share/terminfo` (in fact one: /etc/terminfo points to /run/current-system/sw/share/terminfo).

As $TERMINFO_DIRS is correctly set, in principle everything is ok but as nix tends to be explict about paths, I thought it would be good to be explicit here too and make programs more robust to the loss of the environment variable TERMINFO_DIRS.
