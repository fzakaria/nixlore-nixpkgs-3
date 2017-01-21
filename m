From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix syncthing-gtk hard coded paths
Date: Sat, 21 Jan 2017 18:20:41 +0000
Message-ID: <22012.rc97203480@nixpkgs.nixlore.dev>
In-Reply-To: <22012.patch.bdd5b81f5656@nixpkgs.nixlore.dev>
References: <22012@nixpkgs.nixlore.dev> <22012.patch.bdd5b81f5656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22012#discussion_r97203480
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -25250,6 +25250,7 @@ in {
>        substituteInPlace "scripts/syncthing-gtk" \
>                --replace "/usr/share" "$out/share"
>        substituteInPlace setup.py --replace "version = get_version()" "version = '${version}'"
> +      substituteInPlace syncthing-gtk.desktop --replace "/usr/bin/syncthing-gtk" "$out/usr/bin/syncthing-gtk"

I think `/usr` part should have been removed.
