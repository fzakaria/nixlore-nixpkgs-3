From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Fri, 10 Aug 2018 08:35:41 +0000
Message-ID: <44621.rc209186100@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc208992378@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc208992378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r209186100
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

That sounds like fighting a hack with a hack to me. The fact that callPackage is the solution here is a gross hack. There should be minimal relationship between mkDerivation and callPackage. callPackage just happened to be the easiest way to fix this for legacy code. To me it seems like the preference, if we'd started with cross compilation in mind, would have been to somehow be more explicit, not use this insane splicing that's hard to reason about. I don't think we're solving any problem by requiring the use of callPackage, we're just obscuring the code.
