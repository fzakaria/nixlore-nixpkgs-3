From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: fix qt wrapper
Date: Sun, 08 Sep 2019 14:57:52 +0000
Message-ID: <68309.rc322014033@nixpkgs.nixlore.dev>
In-Reply-To: <68309.patch.24c55e2c9d4b@nixpkgs.nixlore.dev>
References: <68309@nixpkgs.nixlore.dev> <68309.patch.24c55e2c9d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68309#discussion_r322014033
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -30,6 +30,8 @@ in stdenv.mkDerivation rec {
>      sha256 = "0gi4a73szaa8iz5q1gxgpsnyvhhghcfqm6bfwwxbix4m5csbfgh9";
>    };
>  
> +  nativeBuildInputs = [ qt5.wrapQtAppsHook ];

Please read the manual on packaging a qt application
* https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt

Specifically, qt apps should use `mkDerivation`, called with `libsForQt5.callPackage` and not call the `qt5` package set to prevent mismatches of qt versions.
