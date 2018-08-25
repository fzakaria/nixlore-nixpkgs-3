From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Sat, 25 Aug 2018 11:50:24 +0000
Message-ID: <43865.rc212796579@nixpkgs.nixlore.dev>
In-Reply-To: <43865.patch.0c25079958ac@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev> <43865.patch.0c25079958ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#discussion_r212796579
X-GitHub-Login: infinisil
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

@basvandijk These wrappers don't seem to be applied like this, building either `pkgs.futhark` or `pkgs.haskellPackages.futhark` results in raw ELF binaries
