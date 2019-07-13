From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtutilities: init at 5.13.0
Date: Sat, 13 Jul 2019 16:36:25 +0000
Message-ID: <64570.rc303211168@nixpkgs.nixlore.dev>
In-Reply-To: <64570.rc302526433@nixpkgs.nixlore.dev>
References: <64570@nixpkgs.nixlore.dev> <64570.rc302526433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64570#discussion_r303211168
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12955,6 +12955,8 @@ in
>        withQt5 = true;
>      };
>  
> +    qtutilities = callPackage ../development/libraries/qtutilities { };

Oh, thanks. I wasn't sure of that at the beginning because I could notice that some packages _are_ defined twice like that, e.g `qtkeychain`. The missing piece for me was the fact that I couldn't find a way to address it with `nix-build -A`. Now I know it's with `libsForQt${version}.qtkeychain`.
