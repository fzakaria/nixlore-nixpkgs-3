From: "BrunoChevalier" <BrunoChevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add share path to XDG_DATA_DIRS for citrix-receiver
Date: Thu, 29 Aug 2019 23:33:28 +0000
Message-ID: <67689.c526398951@nixpkgs.nixlore.dev>
In-Reply-To: <67689@nixpkgs.nixlore.dev>
References: <67689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67689#issuecomment-526398951
X-GitHub-Login: BrunoChevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed it from `/etc/nixos/configuration.nix`
Then I debugged the `xdg-open` call. I followed the calls from both google-chrome and chromium.
I found a bug in [xdg-mime](https://gitlab.freedesktop.org/xdg/xdg-utils/blob/master/scripts/xdg-mime.in#L76) too while stepping through it. 
If none of `gio`, `gvfs-info` or `gnomevfs-info` are present, `$?` will be 0 because of the last if-check.
Anyway, that's a different issue.

xdg-open [iterates](https://gitlab.freedesktop.org/xdg/xdg-utils/blob/master/scripts/xdg-open.in#L349) over all share folders from `$XDG_DATA_DIRS` looking for the correct `.desktop` file when it needs to execute [open_generic_xdg_mime](https://gitlab.freedesktop.org/xdg/xdg-utils/blob/master/scripts/xdg-open.in#L337) from [open_generic](https://gitlab.freedesktop.org/xdg/xdg-utils/blob/master/scripts/xdg-open.in#L403) when `gio` and `gvfs-info` weren't found in [open_gnome3](https://gitlab.freedesktop.org/xdg/xdg-utils/blob/master/scripts/xdg-open.in#L161)

It should somehow be possible to add the install path's `share` folder to `$XDG_DATA_DIRS`, no?
It seems like other packages are doing this.
