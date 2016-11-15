From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use KDE 5 for the graphical installation DVD
Date: Tue, 15 Nov 2016 20:51:22 +0000
Message-ID: <20433.c260763863@nixpkgs.nixlore.dev>
In-Reply-To: <20433@nixpkgs.nixlore.dev>
References: <20433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20433#issuecomment-260763863
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm surprised there's no size increase. I just upgraded my 16.09 machine from KDE 4 to 5, and the system closure size went from 3.1 GB to 4.3 GB! (And that's despite the fact that I disabled some packages like kde4.ktorrent and kde4.kdemultimedia.)

That includes some multiple-outputs work I did on the installer, so there was some space saving there. There are no Qt 4 applications on the KDE 5 installer, so I added an option to omit support for Qt 4 applications. Between Qt 4 and kdelibs-4, that saves about 0.5 GB.

> BTW, one reason for the size increase is the use of symlinks in the kde-env packages. For example, /nix/store/3bk7hcg6rrsjffniqfckj8c5krxsji7d-kde-env-gwenview-16.08.2 takes 68 MiB. That's because it consists of ~21K symlinks, each of which requires 4 KiB on my ext4 filesystem. In total the upgrade added ~108K symlinks == 432 MiB to the system closure.

That's disturbing. There may not be any good solution here: if I don't build the `kdeEnv` derivation, then we end up with very long lists in `XDG_DATA_DIRS`, `QT_PLUGIN_PATH`, etc. and the applications are slightly slower at runtime. That's probably not enough to justify the link farm. The link farms shouldn't hurt the installer image size much, though, since it uses squashfs! Still, I'll need to fix this before merging so we don't use too much RAM.
