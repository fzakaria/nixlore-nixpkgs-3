From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Sat, 25 Aug 2018 13:33:22 +0000
Message-ID: <43865.rc212798561@nixpkgs.nixlore.dev>
In-Reply-To: <43865.rc212796579@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev> <43865.rc212796579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#discussion_r212798561
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -510,4 +510,20 @@ self: super: builtins.intersectAttrs super {
> [...]
> +  futhark = with pkgs;
> +    let path = stdenv.lib.makeBinPath [ gcc ];
> +    in overrideCabal (addBuildTool super.futhark makeWrapper) (_drv: {
> +      postInstall = ''
> +        wrapProgram $out/bin/futhark-c \
> +          --prefix PATH : "${path}"
> +
> +        wrapProgram $out/bin/futhark-opencl \

This should now be fixed by https://github.com/NixOS/nixpkgs/pull/43865/commits/2cdeee2367ccc478b25a6e1db52d099e3d258896 which I pushed to this PR.

@peti OK with this solution?
