From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwd: 0.12 -> 0.14
Date: Thu, 17 Jan 2019 07:16:11 +0000
Message-ID: <54125.rc248559404@nixpkgs.nixlore.dev>
In-Reply-To: <54125.patch.d5c660c9ddd0@nixpkgs.nixlore.dev>
References: <54125@nixpkgs.nixlore.dev> <54125.patch.d5c660c9ddd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54125#discussion_r248559404
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
> @@ -32,9 +32,6 @@ in stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  # Enable when it works again
> -  enableParallelBuilding = false;
> -
>    configureFlags = [
>      "--with-dbus-datadir=$(out)/etc/"
>      "--with-dbus-busdir=$(out)/usr/share/dbus-1/system-services/"

Can you drop the `usr` here? It should not be there.
