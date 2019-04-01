From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Mon, 01 Apr 2019 03:33:27 +0000
Message-ID: <58634.rc270708697@nixpkgs.nixlore.dev>
In-Reply-To: <58634.rc270686409@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.rc270686409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270708697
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

Well the problem here is actually https://github.com/NixOS/nixpkgs/issues/33956

So what you should do is only patch things that you know won't be installed.
Might not be feasible though if they utilize a million bash scripts in every package.
