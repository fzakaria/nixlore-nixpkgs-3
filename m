From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtxc_dxtn{,_s2tc}: remove from nixpkgs + hardware.opengl options
Date: Mon, 16 Mar 2020 08:44:50 +0000
Message-ID: <82714.rc392859482@nixpkgs.nixlore.dev>
In-Reply-To: <82714.patch.1b89bffcf47d@nixpkgs.nixlore.dev>
References: <82714@nixpkgs.nixlore.dev> <82714.patch.1b89bffcf47d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82714#discussion_r392859482
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
> @@ -12,10 +12,7 @@ let
>  
>    makePackage = p: pkgs.buildEnv {
>      name = "mesa-drivers+txc-${p.mesa.version}";
> -    paths =
> -      [ p.mesa.drivers
> -        (if cfg.s3tcSupport then p.libtxc_dxtn else p.libtxc_dxtn_s2tc)
> -      ];
> +    paths = [ p.mesa.drivers ];

I see no need for `buildEnv` from a single package.  Perhaps `makePackage = p: p.mesa.drivers`, or more likely even scrap the function completely.
