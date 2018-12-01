From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbutils: patch hashbang of lsusb.py
Date: Sat, 01 Dec 2018 13:11:19 +0000
Message-ID: <51312.rc238063088@nixpkgs.nixlore.dev>
In-Reply-To: <51312.patch.4893aeae7a52@nixpkgs.nixlore.dev>
References: <51312@nixpkgs.nixlore.dev> <51312.patch.4893aeae7a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51312#discussion_r238063088
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbutils/default.nix b/pkgs/os-specific/linux/usbutils/default.nix
> @@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
>    postInstall =
>      ''
>        substituteInPlace $out/bin/lsusb.py \
> +        --replace "/usr/bin/env python3" ${python3}/bin/python3 \
>          --replace /usr/share/usb.ids ${hwdata}/share/hwdata/usb.ids

This is broken, try https://github.com/NixOS/nixpkgs/commit/c667c413e1c45d23c79bec26d60d38a0b1001b77
