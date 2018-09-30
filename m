From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] light: 1.1.2 -> 1.2, use new udev support instead of setuid wrapper.
Date: Sun, 30 Sep 2018 21:47:45 +0000
Message-ID: <47554.rc221474664@nixpkgs.nixlore.dev>
In-Reply-To: <47554.patch.5cc251df89d0@nixpkgs.nixlore.dev>
References: <47554@nixpkgs.nixlore.dev> <47554.patch.5cc251df89d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47554#discussion_r221474664
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/light.nix b/nixos/modules/programs/light.nix
> @@ -13,14 +13,14 @@ in
> [...]
>        };
>      };
>    };
>  
>    config = mkIf cfg.enable {
>      environment.systemPackages = [ pkgs.light ];
> -    security.wrappers.light.source = "${pkgs.light.out}/bin/light";
> +    services.udev.packages = [ pkgs.light ];

Do I need to be in a specific group for that?
