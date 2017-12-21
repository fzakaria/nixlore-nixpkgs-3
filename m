From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Thu, 21 Dec 2017 19:03:36 +0000
Message-ID: <32629.rc158354028@nixpkgs.nixlore.dev>
In-Reply-To: <32629.patch.5ebdc4e81c7d@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.patch.5ebdc4e81c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r158354028
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -217,7 +217,10 @@ self: super: builtins.intersectAttrs super {
>  
>    # wxc supports wxGTX >= 3.0, but our current default version points to 2.8.
>    # http://hydra.cryp.to/build/1331287/log/raw
> -  wxc = (addBuildDepend super.wxc self.split).override { wxGTK = pkgs.wxGTK30; };
> +  wxc = (overrideCabal super.wxc (drv: {
> +      buildDepends = (drv.buildDepends or []) ++ [self.split];
> +      postInstall = "cp -v dist/build/libwxc.so.0.92.3.0 $lib/lib/libwxc.so";

Is this related to the multiple-outputs changes or something else? Hardcoding the exact version number here also seems a little brittle. And why is the copy needed, shoudn't cabal install take care to install the wxc library?
