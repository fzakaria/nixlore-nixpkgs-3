From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and enable Bolt to support Thunderbolt 3 settings in GNOME
Date: Tue, 19 Feb 2019 12:40:10 +0000
Message-ID: <56046.rc258020870@nixpkgs.nixlore.dev>
In-Reply-To: <56046.patch.c2a1d01a4b4b@nixpkgs.nixlore.dev>
References: <56046@nixpkgs.nixlore.dev> <56046.patch.c2a1d01a4b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56046#discussion_r258020870
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bolt/default.nix b/pkgs/os-specific/linux/bolt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    glib systemd polkit
> +  ];
> +
> +  postPatch = ''
> +    echo '#!/bin/sh' > scripts/meson-install.sh

I would prefer removing [this line](https://gitlab.freedesktop.org/bolt/bolt/blob/00b3d8a35835b8c856e5de026a0c8316b2ceba90/scripts/meson-install.sh#L11) in a patch so that we do not accidentally ignore something when new commands are added to that file. Or at least add a comment that the script is trying to create `/var/lib/boltd`.
