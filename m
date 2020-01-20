From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.nemo: init at 4.4.1
Date: Mon, 20 Jan 2020 01:27:50 +0000
Message-ID: <77979.rc368342154@nixpkgs.nixlore.dev>
In-Reply-To: <77979@nixpkgs.nixlore.dev>
References: <77979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77979#discussion_r368342154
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

you just need to add `shared-mime-info` to `nativeBuildInputs`
