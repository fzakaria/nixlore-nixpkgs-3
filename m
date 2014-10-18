From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: update 2.10.2 -> 2.11.1
Date: Sat, 18 Oct 2014 07:25:37 +0000
Message-ID: <4410.c59601886@nixpkgs.nixlore.dev>
In-Reply-To: <4410@nixpkgs.nixlore.dev>
References: <4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-59601886
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle this looks good to me, and very similar to what I had in mind anyway. I got deeper into fontconfig issues three weeks ago (time flies too fast), so I would like to integrate my observations into this.

It would be nice to stabilize this **before the release**, so e.g. it does not get locked out of gnome 3.14. I plan to integrate and re-test the ideas tomorrow.

#### Cache
- Upstream versions cache and they did bump `.3` suffix to `.4` this time, so it should be fine to share it.
- `<cachedir>~/.fontconfig</cachedir>` is obsolete and should be just replaced by `<cachedir prefix="xdg">fontconfig</cachedir>`.
- Note: `/var/cache/fontconfig` doesn't have much meaning for us (although we may well keep it). I think on other distros the way is that some complete cache-regeneration is run by the package manager, so all system-wide stuff is cached in there, shared by all users, so each user only has to cache his/her specific changes. We do no such generation (yet; we could put some cache in nix store), so the directory is only written when root uses some fontconfig stuff.

#### Font dirs
- I would add `/run/current-system/sw/*` to font paths. It seems natural to just add fonts to `systemPackages`, so why not pick them up. (We need to keep the special `fonts.fonts` attribute, though, at least for compatibility.)
- Maybe remove the obsoleted `<dir>~/.fonts</dir>`?
- Perhaps put a font or two into the configure option `--with-default-fonts`. It is the list of fonts used when loading config _fails_ for some reason. I hope we would then have at least something readable instead of those rectangles. (However, these would get a build+runtime dependency of fontconfig.)

#### Config inclusion
- We should add `<include prefix="xdg" ignore_missing="yes">fontconfig/conf.d</include>` (for example), so that people can have per-user config modifications. I would probably _not_ make this path depend on fontconfig version, as it's meant for minor config changes, which should be compatible.
- I would reorder the config inclusion from the upstream conf.d to the most user-specific. The best order of adding the config directories is slightly uncertain to me; see https://github.com/NixOS/nixpkgs/issues/1827#issuecomment-57090497.
- Future: consider bohoomil's fontconfig changes, but most likely just optionally adding at nixos-level to `/etc/fonts` (he is maintaining what originally was infinality).
