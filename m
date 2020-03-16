From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtxc_dxtn{,_s2tc}: remove from nixpkgs + hardware.opengl options
Date: Mon, 16 Mar 2020 08:47:04 +0000
Message-ID: <82714.rc392860619@nixpkgs.nixlore.dev>
In-Reply-To: <82714.rc392859482@nixpkgs.nixlore.dev>
References: <82714@nixpkgs.nixlore.dev> <82714.rc392859482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82714#discussion_r392860619
X-GitHub-Login: delroth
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

Done.
