From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add tools to output that we were building anyway
Date: Mon, 07 May 2018 01:56:16 +0000
Message-ID: <39813.rc186313197@nixpkgs.nixlore.dev>
In-Reply-To: <39813.rc185275957@nixpkgs.nixlore.dev>
References: <39813@nixpkgs.nixlore.dev> <39813.rc185275957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39813#discussion_r186313197
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -73,14 +76,21 @@ stdenv.mkDerivation rec {
>      # Add extra configuration
>      mkdir $out/etc/bluetooth
>      ln -s /etc/bluetooth/main.conf $out/etc/bluetooth/main.conf
> +
> +    # Add missing tools, ref https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/bluez

I guess the main question is: why didn't the maintainers have these installed by default? It could just be  a bug but there might also be a valid reason. Definitely not a blocker for this - I am just skeptical of custom install scripts in general.
