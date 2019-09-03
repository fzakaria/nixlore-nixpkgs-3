From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsCache: Fix cross-compiling, missing fc-cache
Date: Tue, 03 Sep 2019 19:31:34 +0000
Message-ID: <67916.rc320441219@nixpkgs.nixlore.dev>
In-Reply-To: <67916.rc319838459@nixpkgs.nixlore.dev>
References: <67916@nixpkgs.nixlore.dev> <67916.rc319838459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67916#discussion_r320441219
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
> @@ -13,6 +13,7 @@ runCommand "fc-cache"
>    }
>    ''
>      export FONTCONFIG_FILE=$(pwd)/fonts.conf
> +    export PATH=$PATH:${fontconfig}/bin

yeah, it looks like it's working too. I'll update that PR this evening.
