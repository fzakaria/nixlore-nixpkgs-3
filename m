From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: reorganize packages
Date: Sat, 27 May 2017 15:34:35 +0000
Message-ID: <26152.rc118822970@nixpkgs.nixlore.dev>
In-Reply-To: <26152.patch.e7530e6a5a1d@nixpkgs.nixlore.dev>
References: <26152@nixpkgs.nixlore.dev> <26152.patch.e7530e6a5a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26152#discussion_r118822970
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18640,49 +18640,59 @@ with pkgs;
> [...]
> +
> +  wine = winePackages.base;
> +
> +  wineStaging = lowPrio (winePackages.full.override {
> +    wineRelease = "staging";
>    });
> -  wineStable = self.wine.override { wineRelease = "stable"; };
> -  wineUnstable = lowPrio (self.wine.override { wineRelease = "unstable"; });

Maybe worth adding `wineUnstable` to `pkgs/top-level/aliases.nix`?
