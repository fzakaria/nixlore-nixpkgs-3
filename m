From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pencil : fix udev dependency
Date: Mon, 18 Jun 2018 15:44:13 +0000
Message-ID: <42147.rc196127558@nixpkgs.nixlore.dev>
In-Reply-To: <42147.rc196015564@nixpkgs.nixlore.dev>
References: <42147@nixpkgs.nixlore.dev> <42147.rc196015564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42147#discussion_r196127558
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pencil/default.nix b/pkgs/applications/graphics/pencil/default.nix
> @@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
>      chmod a+x $out/opt/Pencil/libffmpeg.so
>  
>      # fix missing libudev
> -    ln -s ${udev}/lib/systemd/libsystemd-shared.so $out/opt/Pencil/libudev.so.1
> +    ln -s ${eudev}/lib/libudev.so.1 $out/opt/Pencil/libudev.so.1

@adisbladis Ah this explains why I thought it is the proper one :D (I used gentoo for a very long time in my life)

@Mic92 Yes it works, in a few minutes I'll push the changes.
