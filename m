From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update FOSS EDA tools again
Date: Tue, 20 Aug 2019 16:27:25 +0000
Message-ID: <67022.rc315786596@nixpkgs.nixlore.dev>
In-Reply-To: <67022.patch.287b6b8ccf45@nixpkgs.nixlore.dev>
References: <67022@nixpkgs.nixlore.dev> <67022.patch.287b6b8ccf45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67022#discussion_r315786596
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8155,11 +8155,7 @@ in
>  
>    neko = callPackage ../development/compilers/neko { };
>  
> -  nextpnr = libsForQt5.callPackage ../development/compilers/nextpnr {
> -    # QT 5.12 has a weird regression involving the floorplanning window having
> -    # a 'blank' or 'transparent' background, so fall back to 5.11 for now.
> -    qtbase = qt511.qtbase;

note: The proper way to have done that would have been to use `libsForQt511.callPackage`
