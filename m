From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faudio, wine, vkd3d: add faudio 19.10 and vkd3d 1.1 to wine
Date: Thu, 19 Sep 2019 17:56:27 +0000
Message-ID: <68952.rc326307462@nixpkgs.nixlore.dev>
In-Reply-To: <68952.patch.2ffb08550f9c@nixpkgs.nixlore.dev>
References: <68952@nixpkgs.nixlore.dev> <68952.patch.2ffb08550f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68952#discussion_r326307462
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24469,6 +24471,8 @@ in
>      wineRelease = "staging";
>    });
>  
> +  vkd3d = callPackage ../misc/emulators/wine/vkd3d.nix {};

Just a `let vkd3d = callPackage ./vkd3d.nix {}` inside base.nix, it not used anywhere outside wine (and probably never be). (not sure about faudio)
