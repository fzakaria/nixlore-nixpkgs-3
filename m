From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: https://cache.nixos.org/ -> https://cache.nixos.org
Date: Tue, 26 Nov 2019 15:39:51 +0000
Message-ID: <74271.rc350817015@nixpkgs.nixlore.dev>
In-Reply-To: <74271.patch.6bcfd6854d1a@nixpkgs.nixlore.dev>
References: <74271@nixpkgs.nixlore.dev> <74271.patch.6bcfd6854d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74271#discussion_r350817015
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -380,7 +380,7 @@ in
>    config = {
>  
>      nix.binaryCachePublicKeys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
> -    nix.binaryCaches = [ "https://cache.nixos.org/" ];

That's not a good idea, since there might be someone relying on that slash (cachix is).
