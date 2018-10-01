From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] light: 1.1.2 -> 1.2, use new udev support instead of setuid wrapper.
Date: Mon, 01 Oct 2018 02:25:19 +0000
Message-ID: <47554.rc221485087@nixpkgs.nixlore.dev>
In-Reply-To: <47554.rc221474664@nixpkgs.nixlore.dev>
References: <47554@nixpkgs.nixlore.dev> <47554.rc221474664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47554#discussion_r221485087
X-GitHub-Login: dtzWill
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

Yes, updated the documentation comment to mention it.  Not sure if there's a best practice for managing this sort of group, but personally I'm happy with "video" as a few projects default to it and I'm not sure there's much need to make this too customizable :).  But willing to be convinced otherwise of course.
