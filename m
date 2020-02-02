From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: fix install on macOS
Date: Sun, 02 Feb 2020 10:10:21 +0000
Message-ID: <79067.rc373834087@nixpkgs.nixlore.dev>
In-Reply-To: <79067.patch.1221a6b096ae@nixpkgs.nixlore.dev>
References: <79067@nixpkgs.nixlore.dev> <79067.patch.1221a6b096ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79067#discussion_r373834087
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -10,8 +10,15 @@ mkDerivation rec {
>      sha256 = "0i2385hamhd9i7jdy906cfrd81cybw524j92l87c8pzrkxphignk";
>      fetchSubmodules = true;
>    };
> -  nativeBuildInputs = [ qmake pkgconfig ];
> +  nativeBuildInputs = [ qmake pkgconfig wrapQtAppsHook ];

this already uses the custom deriver that add `wrapQtAppsHook`, so you don't need to add it here explicitly.
