From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: reorganize packages
Date: Sat, 27 May 2017 17:23:20 +0000
Message-ID: <26152.rc118825047@nixpkgs.nixlore.dev>
In-Reply-To: <26152.rc118822970@nixpkgs.nixlore.dev>
References: <26152@nixpkgs.nixlore.dev> <26152.rc118822970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26152#discussion_r118825047
X-GitHub-Login: abbradar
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

@Mic92 Won't it then be built on Hydra? Since we want to stop building most of Wine packages now is the good time to do breaking changes.
