From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: colemak keymap not found
Date: Tue, 31 Jul 2018 07:09:33 +0000
Message-ID: <29413.c409118788@nixpkgs.nixlore.dev>
In-Reply-To: <29413@nixpkgs.nixlore.dev>
References: <29413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29413#issuecomment-409118788
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Arch Linux appears to rename the keymaps files](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/kbd#n29) which is why `loadkeys colemak` works on Arch Linux. This patch was added almost 10 years ago so it seems unlikely that this will be fixed upstream in kbd any time soon. 

Maybe this should be implemented in [kbd.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/kbd.nix)? However this would cause backwards compatibility problems... So maybe it would be better to just provide a symlink from `colemak.map.gz` to `en-latin9.map.gz`.
