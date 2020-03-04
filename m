From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Wed, 04 Mar 2020 21:20:20 +0000
Message-ID: <81207.c594851245@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-594851245
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We can rely on this because it will be linked at /run/current-system/sw/share
> 
> Hmm. On my system, `tree /run/current-system/sw | grep -i ulauncher` returns no results after running `nix-build` on a local nixpkgs.
> 

`sw` structure is like all the subdirs of a nix output linked, so it would be `sw/share/ulauncher`/media`

> > This wraps XDG_DATA_DIRS to always have the nix store path ${ulauncher.out}/share. So this is perfect to rely on.
> 
> Hmm, I guess I don't understand. Should I patch ulauncher so that it, instead of turning `XDG_DATA_DIRS` into an abs path on the first run, stores literally `$XDG_DATA_DIRS/ulauncher/media/google-search-icon.png` in `shortcuts.json` then make the path string absolute (in memory, not in the file) each time ulauncher is run?

Ohh, I see what you mean. If the wrapper adds this entry
```
export XDG_DATA_DIRS='/nix/store/afnicf324bk54w1bw5zi4zydlixgpnr8-ulauncher-5.6.1/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
```

that would defeat the purpose if we choose that entry.

But XDG_DATA_DIRS is a list (in pyxdg)
```
>>> from xdg.BaseDirectory import xdg_config_home, xdg_cache_home, xdg_data_dirs, xdg_data_home
>>> xdg_data_dirs
['/home/worldofpeace/.local/share', '/nix/store/lf040bkq02bq7jar5i3vdnx2dg7x8mpq-tilix-unstable-2019-10-02/share', '/nix/store/kmyl5fj7ak1vxyb5spaxwgh3xkh1zi6p-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13'..]
```

and one of those entries on NixOS will always be `/run/current-system/sw/share`.
(not entirely sure why they use pyxdg here, glib has the same functions).

So similar to how this code is
```
DESKTOP_DIRS = list(filter(os.path.exists, [os.path.join(dir, "applications") for dir in xdg_data_dirs]))
```

we should add something to filter out `/nix/store` because those paths aren't good.
