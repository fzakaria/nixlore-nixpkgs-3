From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Fri, 10 Aug 2018 15:30:53 +0000
Message-ID: <44621.rc209298862@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc208992378@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc208992378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r209298862
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -97,7 +96,7 @@ in
>      system.build.sdImage = pkgs.stdenv.mkDerivation {
>        name = config.sdImage.imageName;
>  
> -      buildInputs = with pkgs; [ dosfstools e2fsprogs mtools libfaketime utillinux ];
> +      nativeBuildInputs = with pkgs.buildPackages; [ dosfstools e2fsprogs mtools libfaketime utillinux ];

Obviously I wasn't suggesting rewriting all of nixpkgs. I was saying that `callPackage` isn't holy in any way in this context. Native build input splicing isn't a great reason to use it when it's not necessary. In fact, I originally thought that splicing worked by mkDerivation checking the nativeBuildInputs and splicing those, not by splicing the package itself; that would have made a bit more sense to me, and would have made this fine.

Regardless, I hadn't thought about the desire to `override` this derivation normally. That's a good point. I've changed it to use `callPackage`, per your suggestion. Seems to work fine.
