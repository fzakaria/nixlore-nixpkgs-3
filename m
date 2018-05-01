From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add tools to output that we were building anyway
Date: Tue, 01 May 2018 17:13:25 +0000
Message-ID: <39813.rc185275957@nixpkgs.nixlore.dev>
In-Reply-To: <39813.patch.4c66aa8938ca@nixpkgs.nixlore.dev>
References: <39813@nixpkgs.nixlore.dev> <39813.patch.4c66aa8938ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39813#discussion_r185275957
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

This doesn't seem like something we should be doing- but I guess if Arch thinks its a good idea. Could you try doing this instead though:

```
substituteInPlace Makefile.tools --replace noinst_PROGRAMS bin_PROGRAMS
```

Not sure if it will work but IMO much cleaner than the for loop.
