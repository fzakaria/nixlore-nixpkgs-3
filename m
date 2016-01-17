From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Ghostscript and CUPS updates
Date: Sun, 17 Jan 2016 13:01:11 +0000
Message-ID: <12368.c172322849@nixpkgs.nixlore.dev>
In-Reply-To: <12368@nixpkgs.nixlore.dev>
References: <12368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12368#issuecomment-172322849
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This progressed into a big printing update. Biggest user-facing changes in my opinion, apart from version bumps, are `gutenprint` improvements. I've managed to build and test this on my primary machine (with lots of packages, including `libreoffice`).
- CUPS, GhostScript, CUPS filters, gutenprint and other packages are updated.
- Gutenprint now has its binaries placed in correct paths and found by CUPS.
- `cups-pk-helper` is now enabled in NixOS module if PolicyKit is also enabled.
- `cupsdConf` and `cupsdFilesConf` options were removed from NixOS module. They allowed one to override complete CUPS configuration, which is probably what we don't want, because we specify necesary paths and things from NixOS configuration there. Instead one can use `extraConf` and `extraFilesConf`.
- Some core "drivers" are also moved from options -- we don't want them to be overriden too.
- Gutenprint now correctly lists its drivers to CUPS (no more fiddling like in https://nixos.org/wiki/Printers , hooray!). PPDs are also updated correctly if `printing.gutenprint` option is used instead of just listing Gutenprint in `drivers`.
- Configuration directory is moved from `/etc/cups` to `/var/lib/cups` -- this is because CUPS uses its configuration directory as state directory, too. This brings us one step closer to possibility of fully immutable `/etc`. Old configurations are migrated automatically.
- `system-config-printer` is updated and patched to look into our `cups-progs` environment as CUPS binary directory.

Notice that there are some unrelated commits (`gimp`-related) -- they are there to ease load on Hydra -- GIMP would be rebuilt with this PR merged anyway.
