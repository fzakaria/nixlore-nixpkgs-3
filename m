From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dolphin-emu fixes and updates
Date: Thu, 22 Aug 2019 07:15:01 +0000
Message-ID: <67235.rc316527546@nixpkgs.nixlore.dev>
In-Reply-To: <67235.patch.c793e0a96181@nixpkgs.nixlore.dev>
References: <67235@nixpkgs.nixlore.dev> <67235.patch.c793e0a96181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67235#discussion_r316527546
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
> @@ -18,29 +18,29 @@ let
> [...]
> +    rev = "c7fc9126aaf447a014af4aed195b17aa593dd49b";
> +    sha256 = "1pf4mxacxhrkvvh9j49ackm8hahl8x0ligmann1pafsb4lw0xbnj";
>    };
>  
>    enableParallelBuilding = true;
>    nativeBuildInputs = [ cmake pkgconfig ]
> -  ++ stdenv.lib.optionals stdenv.isLinux [ makeWrapper ];
> +  ++ lib.optionals stdenv.isLinux [ makeWrapper ];

We won't need this anymore.
