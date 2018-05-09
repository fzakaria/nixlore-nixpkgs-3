From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: master20151216 -> master20171130
Date: Wed, 09 May 2018 07:59:35 +0000
Message-ID: <40030.rc186960457@nixpkgs.nixlore.dev>
In-Reply-To: <40030.patch.d6babe76cad1@nixpkgs.nixlore.dev>
References: <40030@nixpkgs.nixlore.dev> <40030.patch.d6babe76cad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40030#discussion_r186960457
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sunxi-tools/default.nix b/pkgs/development/tools/sunxi-tools/default.nix
> @@ -1,25 +1,25 @@
> [...]
> -    make all misc
> +    make tools misc
>    '';
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp bin2fex fex2bin phoenix_info sunxi-bootinfo sunxi-fel sunxi-fexc sunxi-nand-part sunxi-pio $out/bin
> +    cp bin2fex fex2bin phoenix_info sunxi-bootinfo sunxi-fel sunxi-fexc sunxi-nand-image-builder sunxi-nand-part sunxi-pio $out/bin

Could you see if the default ```make install``` installPhase works? That usually makes maintanence & updates easier.
