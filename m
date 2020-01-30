From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] nixos/lsb.nix: init
Date: Thu, 30 Jan 2020 01:18:33 +0000
Message-ID: <78798.rc372717271@nixpkgs.nixlore.dev>
In-Reply-To: <78798.patch.052e19b32f90@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev> <78798.patch.052e19b32f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798#discussion_r372717271
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/lsb.nix b/nixos/modules/config/lsb.nix
> @@ -0,0 +1,128 @@
> [...]
> +      xdg_utils xorg.xrandr fontconfig cups
> +
> +      # Imaging
> +      foomatic_filters ghostscript
> +    ];
> +
> +    environment.ld-linux = true;
> +  } // lib.mkIf config.environment.lsb.enableDesktop {

Do not use `//` with NixOS modules, see https://github.com/NixOS/nixpkgs/pull/72949.
