From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add tools to output that we were building anyway
Date: Mon, 07 May 2018 06:15:33 +0000
Message-ID: <39813.rc186334213@nixpkgs.nixlore.dev>
In-Reply-To: <39813.rc185275957@nixpkgs.nixlore.dev>
References: <39813@nixpkgs.nixlore.dev> <39813.rc185275957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39813#discussion_r186334213
X-GitHub-Login: peterhoeg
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

Based on my reading of the ML archives, the bluez guys deprecated the existing tools before having the replacements ready and while these tools are experimental, they are needed for certain tasks (example: toggle an adapter to LE mode only) that were previously the responsibility of ```hciconfig``` and ```hcitool```.

The existence of them doesn't mean that the bluetooth daemon starts doing stuff differently so everything should work as normal but we now make low-level manipulation of the bluetooth stack/adapters possible again.
