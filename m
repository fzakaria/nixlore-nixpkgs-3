From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsCache: Fix cross-compiling, missing fc-cache
Date: Mon, 02 Sep 2019 07:40:06 +0000
Message-ID: <67916.rc319838459@nixpkgs.nixlore.dev>
In-Reply-To: <67916.patch.37aa69c76bdf@nixpkgs.nixlore.dev>
References: <67916@nixpkgs.nixlore.dev> <67916.patch.37aa69c76bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67916#discussion_r319838459
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
> @@ -13,6 +13,7 @@ runCommand "fc-cache"
>    }
>    ''
>      export FONTCONFIG_FILE=$(pwd)/fonts.conf
> +    export PATH=$PATH:${fontconfig}/bin

(untested) This line may be unnecessary if you move fontconfig.bin from buildInputs to nativeBuildInputs.
