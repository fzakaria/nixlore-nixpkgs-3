From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Mon, 01 Apr 2019 16:13:50 +0000
Message-ID: <58634.rc270944656@nixpkgs.nixlore.dev>
In-Reply-To: <58634.rc270686409@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.rc270686409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270944656
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-desktop-schemas/default.nix b/pkgs/desktops/deepin/deepin-desktop-schemas/default.nix
> @@ -27,13 +28,36 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''
> +    searchHardCodedPaths
> +    patchShebangs .

Wow they do a lot of stuff for grub https://github.com/linuxdeepin/dde-daemon/commit/42a4b0a021ed372eccca4a4bcf54daac8205f59d

In that case that file isn't even useful on NixOS (In think).

So in general, what you should do is  `patchShebangs absolute/path/to/file/src` but annoyingly it doesn't support multiple arguments https://github.com/NixOS/nixpkgs/issues/57695

So I get by with a `for in` loop and maybe an array if there's a lot of files.
