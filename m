From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] theme-obsidian2: 2.8 -> 2.9
Date: Mon, 26 Aug 2019 13:21:01 +0000
Message-ID: <67501.rc317599310@nixpkgs.nixlore.dev>
In-Reply-To: <67501.patch.1f44e7116176@nixpkgs.nixlore.dev>
References: <67501@nixpkgs.nixlore.dev> <67501.patch.1f44e7116176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67501#discussion_r317599310
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/obsidian2/default.nix b/pkgs/data/themes/obsidian2/default.nix
> @@ -2,21 +2,17 @@
> [...]
>  
>    propagatedUserEnvPkgs = [ gtk-engine-murrine ];
>  
> -  postPatch = ''
> -    sed -i -e 's|Obsidian-2-Local|Obsidian-2|' Obsidian-2/index.theme
> -  '';
> -
>    installPhase = ''

Please add ```runHook preInstall``` (and ```runHook postInstall``` at the end) when overriding the whole phase.
