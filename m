From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OCRmyPDF: v.5.4.3
Date: Sun, 26 Nov 2017 03:14:11 +0000
Message-ID: <32053.rc153058959@nixpkgs.nixlore.dev>
In-Reply-To: <32053.patch.77ab4f03c609@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev> <32053.patch.77ab4f03c609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053#discussion_r153058959
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15909,6 +15909,8 @@ with pkgs;
>  
>    notion = callPackage ../applications/window-managers/notion { };
>  
> +  ocrmypdf = callPackage ../applications/graphics/ocrmypdf { };

It is better to use `pythonPackages.callPackage`, and list python dependencies in the arguments of the function that returns the derivation.
