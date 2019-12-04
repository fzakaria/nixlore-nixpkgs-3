From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: 5.50 -> 5.52
Date: Wed, 04 Dec 2019 21:10:23 +0000
Message-ID: <74995.rc353984124@nixpkgs.nixlore.dev>
In-Reply-To: <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
References: <74995@nixpkgs.nixlore.dev> <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74995#discussion_r353984124
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -1,49 +1,56 @@
> [...]
> -    })
> -  ];
> -
>    postConfigure = ''
>      substituteInPlace tools/hid2hci.rules \
>        --replace /sbin/udevadm ${systemd}/bin/udevadm \
>        --replace "hid2hci " "$out/lib/udev/hid2hci "
>    '';

This is better suited to `postPatch`.
