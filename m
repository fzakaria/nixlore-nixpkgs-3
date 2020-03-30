From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix build
Date: Mon, 30 Mar 2020 08:38:30 +0000
Message-ID: <83757.rc400018273@nixpkgs.nixlore.dev>
In-Reply-To: <83757.patch.c6b5228e6569@nixpkgs.nixlore.dev>
References: <83757@nixpkgs.nixlore.dev> <83757.patch.c6b5228e6569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83757#discussion_r400018273
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1489,4 +1489,7 @@ self: super: {
>    # Needs a version that's newer than LTS-15.x provides.
>    weeder = super.weeder.override { generic-lens = self.generic-lens_2_0_0_0;  };
>  
> +  polysemy-plugin = super.polysemy-plugin.override {
> +    ghc-tcplugins-extra = self.ghc-tcplugins-extra_0_3_2;
> +  };

Could you add a comment here about why this is needed?

Also, could you open an issue upstream about fixing this (if it makes sense)?

If you wanted to get `polysemy-plugin` into Stackage, then you wouldn't have to worry about fixing up this kind of stuff in the future.
