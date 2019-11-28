From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 22:46:22 +0000
Message-ID: <74242.rc351939047@nixpkgs.nixlore.dev>
In-Reply-To: <74242.rc351932911@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.rc351932911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r351939047
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo/0002-patch-remove-update-mime-db-script.patch b/pkgs/desktops/cinnamon/nemo/0002-patch-remove-update-mime-db-script.patch
> @@ -0,0 +1,27 @@
> [...]
> +-import os
> +-import subprocess
> +
> +-mimedir = os.path.join(os.environ['MESON_INSTALL_PREFIX'], 'share', 'mime')
> +-
> +-if not os.environ.get('DESTDIR'):
> +-    print('Updating mime database...')
> +-    subprocess.call(['update-mime-database', mimedir])

It isn't but you now have to maintain this patch. That dependency is already in the runtime closure so you don't lose much by having it ran.
